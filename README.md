# ECG Signal Processing and Classification (MATLAB)

A MATLAB workflow for processing four supplied signal recordings, segmenting them into windows, extracting statistical and spectral features, optionally reducing the feature space, and testing classification methods. The supplied plots have ECG-like periodic complexes, and the dataset owner identifies the recordings as ECG. The original archive does not contain a dataset citation or data dictionary, so the provenance and class definitions still need to be documented.

> **Important:** The source code contains several EMG-oriented feature names/comments (for example, `calculate_iemg` and `IEMG`). These names do not establish that the recordings are EMG. This repository preserves the supplied implementation; it does not claim that every feature is clinically appropriate or validated for ECG. Review and justify the feature set before reporting scientific results.

## Project structure

```text
ecg-signal-processing-classification/
├── maincode.m
├── src/                   # Filtering, windowing, feature, plotting and ML functions
├── data/raw/              # a1.csv ... a4.csv (original supplied files)
├── figures/               # Example plots supplied with the project
├── .gitignore
└── README.md
```

## Workflow in the supplied script

1. Read four CSV files and use the first column of each.
2. Remove the configured initial samples and subtract the mean.
3. Apply a fourth-order Butterworth band-pass filter (1–90 Hz, with `fs = 200 Hz` in the supplied settings).
4. Segment the recordings into 5,000-sample windows.
5. Extract 24 statistical, amplitude, temporal and spectral features.
6. Optionally apply PCA, LDA or LASSO feature reduction.
7. Optionally run MLP, SVM, KNN, Gaussian mixture, decision tree or SOM routines.

## Requirements

- MATLAB with `readmatrix` support.
- Signal Processing Toolbox for `butter` and `filtfilt`.
- Statistics and Machine Learning Toolbox for functions such as `pca`, `fitcecoc`, `fitcknn`, `fitctree`, `fitgmdist` and `confusionmat`.
- Neural Network functionality for `patternnet`, `train` and `selforgmap` if those options are enabled.

## Run

1. Open the repository root as the current folder in MATLAB.
2. Run `maincode`. The script adds `src/` to the MATLAB path and reads data from `data/raw/`.

## Main configuration

The principal settings are at the top of `maincode.m`: `O_L` (retained samples), `w_s` (window length), `o_r` (overlap setting), `fs` (sampling frequency), filter cutoffs/order, feature-reduction switches, and classifier switches. All classifier and feature-reduction switches are disabled by default; the default run does not produce classifier performance metrics.

## Limitations to review before publication

- The original archive has no data citation, data dictionary, or explanation of the four class labels. Add these details if available.
- The script includes EMG-associated feature names/comments such as `IEMG` / `calculate_iemg`. Their suitability for ECG should be justified or replaced with ECG-motivated features (for example, QRS morphology, RR intervals, heart-rate variability, and delineated P/QRS/T features, as appropriate to the task).
- Feature 8 and feature 9 both call `calculate_third_temporal_moment`, although feature 9's comment says fourth temporal moment.
- GMM and SOM are unsupervised; cluster/neuron IDs need label mapping before standard classification metrics can be interpreted.
- The decision-tree routine evaluates on the training data in its current implementation, so its accuracy is not a held-out test estimate.
- The 1–90 Hz filter settings should be checked against the ECG acquisition protocol and the intended analysis; do not assume they are universally appropriate.
- The code has not been independently executed/validated in MATLAB as part of this packaging step.

## Contributing

Contributions are welcome!

This project is open to developers, biomedical engineers, students, and researchers interested in ECG signal processing and classification.

You can contribute by:

- Improving ECG preprocessing and filtering methods.
- Exploring ECG-specific feature extraction techniques.
- Implementing and comparing classification algorithms.
- Improving model evaluation and validation.
- Sharing research papers and scientific references.
- Reporting bugs and suggesting new features.

### How to Get Involved

1. Check the [open Issues](../../issues) for existing tasks.
2. Share your ideas through [GitHub Discussions](../../discussions).
3. Comment on an Issue before starting substantial work.
4. Fork the repository and create a branch.
5. Submit a Pull Request with a clear description of your changes.

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting your contributions.

Every contribution, whether technical or research-oriented, is appreciated!


## Data and license

The four CSV files and two figures are retained from the supplied archive. Confirm that you have permission to publish the data. No license was present in the source archive; add one only after confirming the rights to do so.
