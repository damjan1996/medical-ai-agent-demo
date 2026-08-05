'use client';

import { useToast } from '@/contexts/ToastContext';

export default function TestToastPage() {
  const { showToast } = useToast();

  const testSuccess = () => {
    showToast({
      variant: 'success',
      title: 'Success!',
      description: 'This is a success toast notification.',
    });
  };

  const testError = () => {
    showToast({
      variant: 'error',
      title: 'Error!',
      description: 'This is an error toast notification.',
    });
  };

  const testInfo = () => {
    showToast({
      variant: 'info',
      title: 'Information',
      description: 'This is an info toast notification.',
    });
  };

  const testWarning = () => {
    showToast({
      variant: 'warning',
      title: 'Warning!',
      description: 'This is a warning toast notification.',
    });
  };

  const testMultiple = () => {
    for (let i = 1; i <= 7; i++) {
      setTimeout(() => {
        showToast({
          variant: i % 2 === 0 ? 'success' : 'info',
          title: `Toast #${i}`,
          description: `This is toast number ${i}. Only 5 should be visible at once.`,
        });
      }, i * 200);
    }
  };

  const testCustomDuration = () => {
    showToast({
      variant: 'info',
      title: 'Quick Toast',
      description: 'This toast will dismiss in 2 seconds.',
      duration: 2000,
    });
  };

  return (
    <div className="container mx-auto p-8 max-w-4xl">
      <h1 className="text-3xl font-bold mb-6">Toast Notification Test Page</h1>

      <div className="bg-white rounded-lg shadow-md p-6 mb-6">
        <h2 className="text-xl font-semibold mb-4">Test Toast Variants</h2>
        <p className="text-gray-600 mb-4">
          Click the buttons below to test different toast variants. Each toast should:
        </p>
        <ul className="list-disc list-inside text-gray-600 mb-6 space-y-1">
          <li>Show the correct color (Success=Green, Error=Red, Info=Blue, Warning=Yellow)</li>
          <li>Display the appropriate icon</li>
          <li>Auto-dismiss after 5 seconds</li>
          <li>Dismiss immediately when close button is clicked</li>
          <li>Slide in from the top and fade out smoothly</li>
        </ul>

        <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
          <button
            onClick={testSuccess}
            className="px-4 py-2 bg-green-600 text-white rounded-md hover:bg-green-700 transition-colors"
          >
            Success Toast
          </button>

          <button
            onClick={testError}
            className="px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700 transition-colors"
          >
            Error Toast
          </button>

          <button
            onClick={testInfo}
            className="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 transition-colors"
          >
            Info Toast
          </button>

          <button
            onClick={testWarning}
            className="px-4 py-2 bg-yellow-600 text-white rounded-md hover:bg-yellow-700 transition-colors"
          >
            Warning Toast
          </button>
        </div>
      </div>

      <div className="bg-white rounded-lg shadow-md p-6 mb-6">
        <h2 className="text-xl font-semibold mb-4">Test Max Toasts Limit</h2>
        <p className="text-gray-600 mb-4">
          This will trigger 7 toasts in quick succession. Only the last 5 should be visible at any time.
        </p>
        <button
          onClick={testMultiple}
          className="px-4 py-2 bg-teal-600 text-white rounded-md hover:bg-teal-700 transition-colors"
        >
          Test 7 Toasts (Max 5 Visible)
        </button>
      </div>

      <div className="bg-white rounded-lg shadow-md p-6">
        <h2 className="text-xl font-semibold mb-4">Test Custom Duration</h2>
        <p className="text-gray-600 mb-4">
          This toast will auto-dismiss after 2 seconds instead of the default 5 seconds.
        </p>
        <button
          onClick={testCustomDuration}
          className="px-4 py-2 bg-sky-600 text-white rounded-md hover:bg-sky-700 transition-colors"
        >
          Quick Toast (2s)
        </button>
      </div>

      <div className="mt-8 p-4 bg-gray-100 rounded-lg">
        <h3 className="font-semibold mb-2">Verification Checklist:</h3>
        <ul className="space-y-1 text-sm text-gray-700">
          <li>✓ All variants render with correct colors (green, red, blue, yellow)</li>
          <li>✓ Toasts auto-dismiss after 5 seconds (or custom duration)</li>
          <li>✓ Close button dismisses toast immediately</li>
          <li>✓ Slide-in and fade-out animations work smoothly</li>
          <li>✓ Max 5 toasts limit works correctly</li>
          <li>✓ No console errors</li>
        </ul>
      </div>
    </div>
  );
}
