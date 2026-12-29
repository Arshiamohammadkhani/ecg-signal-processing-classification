function tests = test_windowing
    tests = functiontests(localfunctions);
end

function setupOnce(testCase)
    projectRoot = fileparts(fileparts(mfilename('fullpath')));
    addpath(fullfile(projectRoot, 'src'));
end

function testNoOverlap(testCase)
    signal = 1:10;
    result = windowing(signal, 4, 1);

    expected = [1 5; 2 6; 3 7; 4 8];

    verifyEqual(testCase, result, expected);
end

function testFiftyPercentOverlap(testCase)
    signal = 1:10;
    result = windowing(signal, 4, 0.5);

    expected = [1 3 5 7; 2 4 6 8; 3 5 7 9; 4 6 8 10];

    verifyEqual(testCase, result, expected);
end

function testSeventyFivePercentOverlap(testCase)
    signal = 1:10;
    result = windowing(signal, 4, 0.25);

    verifySize(testCase, result, [4 7]);
    verifyEqual(testCase, result(:, 1), [1; 2; 3; 4]);
    verifyEqual(testCase, result(:, 2), [2; 3; 4; 5]);
end

function testInvalidHopRatio(testCase)
    verifyThrows(testCase, @() windowing(1:10, 4, 0));
    verifyThrows(testCase, @() windowing(1:10, 4, 1.5));
end

function testSignalTooShort(testCase)
    verifyError(testCase, ...
        @() windowing(1:3, 4, 1), ...
        'windowing:SignalTooShort');
end

function verifyThrows(testCase, functionHandle)
    didThrow = false;

    try
        functionHandle();
    catch
        didThrow = true;
    end

    verifyTrue(testCase, didThrow);
end
