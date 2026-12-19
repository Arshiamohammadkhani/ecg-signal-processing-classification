clc
clearvars
close all

% Resolve project paths so the script can be launched from any directory.
projectRoot = fileparts(mfilename('fullpath'));
addpath(fullfile(projectRoot, 'src'));
dataDir = fullfile(projectRoot, 'data', 'raw');

%% number
n_data=4;               % number of data
N_R_B=100;              % The number of data that must be removed from the beginning of the matrix
N_R_E=0;              % The number of data that must be removed from the END of the matrix
O_L=907000;              %The optimal length of each data
w_s=5000;               %window size
o_r=1;                  %overlap ratio between 0 to 1 , 1 1 means without overlap
fs=200;                %sampling frequency
cutoff_freq_low= 1;    %cutoff_freq_low in butterworth filter
cutoff_freq_high=90;   %cutoff_freq_high in butterworth filter
order=4;                %order in butterworth filter
v=2 ;                   %v-order in feature extraction
sig=[];
t=1/fs:1/fs:w_s/fs;


%% feature reducton  selector
pca_f_r=0;              % if f_r=1  pca methode selected
lda_f_r=0;              % if f_r=1  lda methode selected
lasso_f_r=0;            %if f_r=1 L1 Regularization (LASSO)methode selected

num_components=9;



%% classifiers selector

mlp_clss=0;             %mlp_clss=1 ANN methode selected
hidden_neurons=50;
train_percent=0.7;
validation_percent=0.15;

svm_clss=0;             %svm_clss=1 SVM methode 

knn_clss=0;             %knn_clss=1 KNN methode

GMM_clss=0;             %GMM_clss=1 GMM methode
C_N=12;                  %number of class

D_T=0;                  %Decision Tree Classification

SOM_C=0;                %SOM_C=1 SOM methode
num_epochs=64;
grid_size=[3,3];
%% data reading
for i = 1:n_data
    file_name = sprintf('a%d.csv', i);
    data = readmatrix(fullfile(dataDir, file_name));
    data=data(N_R_B:end-N_R_E,1);
    data=data(1:O_L,1);
    data=data-mean(data);
    data=butterworth_bandpass_filter(data, fs, cutoff_freq_low, cutoff_freq_high, order);
    data=windowing(data, w_s, o_r);
    data(w_s+1,:)=i;
    sig=cat(2,sig,data);
end
sig=sig';

%% plot data sample
plot_random_data_by_class(sig, fs)


%% feature extraction

for i=1:size(sig,1)
    fea(i,1) = mean(sig(i,1:end-1));
    fea(i,2) = median(sig(i,1:end-1));
    fea(i,3) = var(sig(i,1:end-1));
    fea(i,4) = rms(sig(i,1:end-1));
    fea(i,5) = count_zero_crossings(sig(i,1:end-1));  %Number of zero crossings in the signal.
    fea(i,6) = calculate_iemg(sig(i,1:end-1));  %Integrated EMG
    fea(i,7) = calculate_ssi(sig(i,1:end-1));  %Simple square integral
    fea(i,8) = calculate_third_temporal_moment(sig(i,1:end-1));  %Absolute value of the 3rd temporal moment
    fea(i,9) = calculate_third_temporal_moment(sig(i,1:end-1));  %Absolute value of the 4th temporal moment 
    fea(i,10) = calculate_fifth_temporal_moment(sig(i,1:end-1));  %Absolute value of the 5th temporal moment 
    fea(i,11) = calculate_v_order(sig(i,1:end-1), v); % v order
    fea(i,12) = calculate_log_detector(sig(i,1:end-1));
    fea(i,13) = calculate_waveform_length(sig(i,1:end-1));
    fea(i,14) = calculate_average_amplitude_change(sig(i,1:end-1));
    fea(i,15) = calculate_difference_abs_std_value(sig(i,1:end-1)); %Difference absolute standard deviation value
    fea(i,16) = calculate_first_burst_amplitude(sig(i,1:end-1), fs); %Amplitude of the first burst
    fea(i,17) = calculate_mean_frequency(sig(i,1:end-1), fs); %Mean frequency
    fea(i,18) = calculate_median_frequency(sig(i,1:end-1), fs); %Median frequency
    fea(i,19) = calculate_peak_frequency(sig(i,1:end-1), fs);
    fea(i,20) = calculate_mean_power(sig(i,1:end-1), fs);
    fea(i,21) = calculate_total_power(sig(i,1:end-1), fs);
    fea(i,22) = calculate_spectral_moment_1(sig(i,1:end-1), fs);
    fea(i,23) = calculate_spectral_moment_2(sig(i,1:end-1), fs);
    fea(i,24) = calculate_spectral_moment_3(sig(i,1:end-1), fs);

end
    fea(:,size(fea,2)+1) = sig(:,end);

    %% plot rms-mdf plot
    
plot_data_by_class(fea)


%% feature reduction    
    
    if pca_f_r==1
       fea = pca_feature_selection(fea, num_components);
    end
    if lda_f_r==1  
       [fea, selected_features] = lda_reduction(sig(:,1:end-1), sig(:,end), num_components);
    end
    if lasso_f_r==1
fea = lasso_feature_selection(sig(:,1:end-1), sig(:,end), num_components); 
    end
    
%% classifiers 

    %fea=shuffle_rows(fea);
    
    
    if mlp_clss==1
    [accuracy, confusion_matrix] = mlp_classifier(fea, hidden_neurons, train_percent, validation_percent);
    end  
    if svm_clss==1    
    [accuracy, confusion_matrix] = svm_classifier(fea(:,1:end-1), fea(:,end));
    end
    if knn_clss==1        
    [accuracy, confusion_matrix] = knn_classifier(fea(:,1:end-1), fea(:,end), train_percent);
    end
    if GMM_clss==1  
    [accuracy, confusion_matrix] = GMMClassification(fea, C_N);
    end
    if D_T==1  
    [accuracy, confusion_matrix] = DecisionTreeClassification(fea);
    end
    if SOM_C==1
    [accuracy, confusion_matrix] = som_classifier(fea, grid_size, num_epochs);
    end
    
 figure   
    subplot(2,2,1)
    plot(fea(1:181,12));
    subplot(2,2,2)
    plot(fea(182:362,12));  
    subplot(2,2,3)
    plot(fea(363:543,12));
    subplot(2,2,4)
    plot(fea(544:724,12));