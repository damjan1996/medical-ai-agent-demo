export type StrengthLevel = 'weak' | 'fair' | 'good' | 'strong';

export interface PasswordRequirement {
  id: string;
  label: string;
  met: boolean;
}

export interface PasswordStrength {
  score: number; // 0-4
  level: StrengthLevel;
  requirements: PasswordRequirement[];
}

const MIN_LENGTH = 8;

export function calculatePasswordStrength(password: string): PasswordStrength {
  const requirements: PasswordRequirement[] = [
    {
      id: 'minLength',
      label: 'At least 8 characters',
      met: password.length >= MIN_LENGTH,
    },
    {
      id: 'uppercase',
      label: 'Contains uppercase letter',
      met: /[A-Z]/.test(password),
    },
    {
      id: 'lowercase',
      label: 'Contains lowercase letter',
      met: /[a-z]/.test(password),
    },
    {
      id: 'numbers',
      label: 'Contains number',
      met: /\d/.test(password),
    },
    {
      id: 'specialChars',
      label: 'Contains special character',
      met: /[!@#$%^&*(),.?":{}|<>]/.test(password),
    },
  ];

  const metRequirements = requirements.filter((req) => req.met).length;
  const score = metRequirements;

  let level: StrengthLevel;
  if (score <= 1) {
    level = 'weak';
  } else if (score === 2) {
    level = 'fair';
  } else if (score === 3) {
    level = 'good';
  } else {
    level = 'strong';
  }

  return {
    score,
    level,
    requirements,
  };
}
