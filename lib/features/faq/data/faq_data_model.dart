class FaqDataModel {
  final String question;
  final String answer;
  final String category;

  const FaqDataModel({
    required this.question,
    required this.answer,
    required this.category,
  });
}

const List<FaqDataModel> faqData = [
  // =========================
  // Blood Donation Basics
  // =========================

  FaqDataModel(
    category: 'Blood Donation',
    question: 'What is blood donation?',
    answer:
        'Blood donation is the process of voluntarily giving blood to help patients who need blood transfusions. Donated blood can support patients during surgeries, accidents, cancer treatment, and other medical conditions.',
  ),

  FaqDataModel(
    category: 'Blood Donation',
    question: 'Why is blood donation important?',
    answer:
        'Blood donation helps maintain an available blood supply for patients who need transfusions. A single donation may be separated into different blood components that can help more than one patient.',
  ),

  FaqDataModel(
    category: 'Blood Donation',
    question: 'Is blood donation safe?',
    answer:
        'Blood donation is generally safe when performed by trained medical professionals using sterile, single-use equipment. The medical team checks your eligibility and monitors your condition during the process.',
  ),

  FaqDataModel(
    category: 'Blood Donation',
    question: 'Does donating blood weaken the immune system?',
    answer:
        'Blood donation does not normally cause permanent damage to the immune system. Your body replaces the donated blood components over time. Follow the medical team instructions after donation.',
  ),

  FaqDataModel(
    category: 'Blood Donation',
    question: 'How long does blood donation take?',
    answer:
        'The total visit includes registration, medical screening, donation, and recovery. The actual donation time depends on the type of blood donation and the donation center.',
  ),

  FaqDataModel(
    category: 'Blood Donation',
    question: 'How often can I donate blood?',
    answer:
        'The permitted interval depends on the type of donation, your health, and local blood donation regulations. Always confirm your next eligible donation date with the blood bank.',
  ),

  FaqDataModel(
    category: 'Blood Donation',
    question: 'What blood donation types are available?',
    answer:
        'Common donation types include whole blood donation, platelet donation, plasma donation, and double red cell donation. Availability depends on the donation center.',
  ),

  FaqDataModel(
    category: 'Blood Donation',
    question: 'What is the difference between whole blood and plasma donation?',
    answer:
        'Whole blood donation collects blood containing red cells, white cells, platelets, and plasma. Plasma donation collects the liquid component of blood using a specialized process.',
  ),

  // =========================
  // Donor Eligibility
  // =========================
  FaqDataModel(
    category: 'Donor Eligibility',
    question: 'Who can donate blood?',
    answer:
        'People who are in good health may be eligible to donate blood. Eligibility depends on age, weight, medical history, hemoglobin level, medications, and the rules of the local blood donation center.',
  ),

  FaqDataModel(
    category: 'Donor Eligibility',
    question: 'What health conditions may prevent blood donation?',
    answer:
        'Some conditions, such as anemia, active infections, certain chronic diseases, and other medical conditions, may prevent or temporarily delay donation. The medical team must evaluate each case.',
  ),

  FaqDataModel(
    category: 'Donor Eligibility',
    question: 'Can I donate blood while taking medication?',
    answer:
        'It depends on the medication and the medical condition being treated. Tell the medical team about all medications you take. Never stop prescribed medication just to donate blood.',
  ),

  FaqDataModel(
    category: 'Donor Eligibility',
    question: 'Can I donate blood if I have a cold or fever?',
    answer:
        'You should not donate while feeling unwell or having an active infection. Contact the donation center to know when you can safely donate.',
  ),

  FaqDataModel(
    category: 'Donor Eligibility',
    question: 'Can pregnant or breastfeeding women donate blood?',
    answer:
        'Pregnancy and breastfeeding may affect donation eligibility. The required waiting period depends on medical guidance and local regulations. Consult the blood bank before donating.',
  ),

  FaqDataModel(
    category: 'Donor Eligibility',
    question: 'Can I donate blood if I have anemia?',
    answer:
        'People with anemia may not be eligible to donate because donation can worsen their condition. A medical professional should evaluate your hemoglobin level and overall health.',
  ),

  FaqDataModel(
    category: 'Donor Eligibility',
    question: 'Does my blood type affect my eligibility?',
    answer:
        'Your blood type helps determine which patients may benefit from your donation. However, eligibility also depends on your general health and medical screening.',
  ),

  // =========================
  // Before and After Donation
  // =========================
  FaqDataModel(
    category: 'Donation Preparation',
    question: 'What should I do before donating blood?',
    answer:
        'Get enough sleep, eat a balanced meal, drink enough water, and inform the medical team about your medical history and medications. Follow any additional instructions from the donation center.',
  ),

  FaqDataModel(
    category: 'Donation Preparation',
    question: 'What should I avoid before donating blood?',
    answer:
        'Avoid donating when you are sick, dehydrated, or feeling unwell. Follow the donation center guidance regarding food, drinks, medications, and physical activity.',
  ),

  FaqDataModel(
    category: 'After Donation',
    question: 'What should I do after donating blood?',
    answer:
        'Rest for the period recommended by the medical team, drink fluids, have a snack if advised, and avoid strenuous activities until you feel well. Follow the instructions given by the donation center.',
  ),

  FaqDataModel(
    category: 'After Donation',
    question: 'Are there any side effects after blood donation?',
    answer:
        'Some donors may experience temporary dizziness, tiredness, or bruising around the needle site. Inform the medical staff if you feel unwell or experience unusual symptoms.',
  ),

  FaqDataModel(
    category: 'After Donation',
    question: 'Why might I feel dizzy after donating blood?',
    answer:
        'Dizziness may happen temporarily after donation. Sit or lie down and inform the donation center staff. If symptoms are severe, persistent, or accompanied by other concerning symptoms, seek medical attention.',
  ),

  FaqDataModel(
    category: 'After Donation',
    question: 'When can I exercise after donating blood?',
    answer:
        'Avoid strenuous exercise and heavy lifting immediately after donation. Follow the recovery instructions provided by the medical team before returning to intense physical activity.',
  ),

  // =========================
  // Blood Types
  // =========================
  FaqDataModel(
    category: 'Blood Types',
    question: 'What are the main blood groups?',
    answer:
        'The main ABO blood groups are A, B, AB, and O. Each group can also be Rh positive or Rh negative.',
  ),

  FaqDataModel(
    category: 'Blood Types',
    question: 'What is the universal red blood cell donor type?',
    answer:
        'O negative red blood cells are commonly described as the universal red cell donor type in emergency settings. However, medical professionals must still follow blood compatibility and crossmatching procedures whenever possible.',
  ),

  FaqDataModel(
    category: 'Blood Types',
    question: 'Can a person receive blood from any blood group?',
    answer:
        'No. Blood transfusion compatibility depends on ABO and Rh blood groups and other medical factors. The hospital must perform the necessary compatibility tests before transfusion.',
  ),

  FaqDataModel(
    category: 'Blood Types',
    question: 'What is Rh factor?',
    answer:
        'Rh factor is a protein that may be present on red blood cells. If it is present, the blood type is Rh positive. If it is absent, the blood type is Rh negative.',
  ),

  // =========================
  // LifeFlow Application
  // =========================
  FaqDataModel(
    category: 'LifeFlow App',
    question: 'What is LifeFlow?',
    answer:
        'LifeFlow is an application designed to connect people who need blood with potential donors, hospitals, and blood banks. It helps users access blood donation information and available blood requests.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'How can I create a LifeFlow account?',
    answer:
        'Open the application, navigate to the Sign Up screen, enter the required information, and follow the registration instructions displayed in the application.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'What should I do if I forget my password?',
    answer:
        'Open the Login screen, select Forgot Password, and follow the instructions to reset your password using your registered email address.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'Can every user create a blood request?',
    answer:
        'Creating blood requests is intended for authorized hospital and blood bank accounts. Regular users can browse and view available blood requests.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'How can I find a blood request?',
    answer:
        'Open the Blood Requests section to browse available requests. Use the search and filter options provided by the application to find relevant requests.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'Can I search for blood requests by blood type?',
    answer:
        'The application provides search and filtering functionality for blood requests. Use the available filters to narrow down the displayed results.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'How can I receive notifications?',
    answer:
        'LifeFlow includes a notifications feature. Make sure notifications are enabled for the application in your device settings. Actual notification delivery depends on the available notification services and your account configuration.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'How can I find hospitals and blood banks?',
    answer:
        'Open the Organizations section to browse the organizations available in LifeFlow. The displayed information depends on the data registered in the application.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question:
        'Does LifeFlow determine whether I am medically eligible to donate?',
    answer:
        'No. LifeFlow provides information and helps connect users with blood donation services. Only qualified medical professionals at an authorized donation center can determine your eligibility.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'Can I rely on LifeFlow for emergency medical treatment?',
    answer:
        'No. LifeFlow is not a substitute for emergency medical services. In a medical emergency, contact the appropriate emergency services or go to the nearest emergency department.',
  ),

  FaqDataModel(
    category: 'LifeFlow App',
    question: 'What should I do if I find incorrect information?',
    answer:
        'Contact the application support team or the responsible organization using the available communication channels so the information can be reviewed.',
  ),
];
