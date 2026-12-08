const copy = {
  vi: {
    releases: 'Phát hành',
    pill: 'CYBER · AURORA · PEARL · MIDNIGHT',
    heading: 'Không gian làm việc kính công nghệ cho Windows 11.',
    lead: 'Dock kính lỏng, Dynamic Island, Launchpad, Tìm kiếm nhanh và tiện ích desktop — viết thuần bằng Rust và DirectComposition.',
    download: 'Tải FCMA v0.3.0',
    repo: 'Xem trên GitHub',
    f1Title: 'Giao diện Cyber Glass',
    f1Desc: '4 phong cách chuyển nhanh: Cyber, Aurora, Pearl và Midnight. Giữ nguyên phím tắt và thiết lập riêng tư khi đổi giao diện.',
    f2Title: 'Dynamic Island & Dock',
    f2Desc: 'Điều khiển nhạc, lời bài hát, tệp tải xuống, kệ kéo thả và thanh Dock mượt mà tối ưu GPU trên Windows 11.',
    f3Title: 'Hiệu năng thuần Rust',
    f3Desc: 'Không chạy Electron, tiêu thụ bộ nhớ thấp, tự khởi động và tính năng nhạy cảm hoàn toàn theo lựa chọn người dùng.',
    back: 'GitHub tuan991/FCMA',
  },
  en: {
    releases: 'Releases',
    pill: 'CYBER · AURORA · PEARL · MIDNIGHT',
    heading: 'Next-gen glass workspace for Windows 11.',
    lead: 'Liquid-glass Dock, Dynamic Island, Launchpad, Quick Search, and desktop widgets — built natively in Rust and DirectComposition.',
    download: 'Download FCMA v0.3.0',
    repo: 'Explore on GitHub',
    f1Title: 'Cyber Glass UI',
    f1Desc: '4 instant visual presets: Cyber, Aurora, Pearl, and Midnight. Switch looks anytime while keeping shortcuts and privacy settings intact.',
    f2Title: 'Dynamic Island & Dock',
    f2Desc: 'Live media controls, synced lyrics, downloads shelf, drop zone, and GPU-accelerated translucent Dock tailored for Windows 11.',
    f3Title: 'Native Rust Performance',
    f3Desc: 'Zero Electron overhead, lightweight memory footprint, and strictly opt-in autostart, taskbar takeover, and clipboard history.',
    back: 'GitHub tuan991/FCMA',
  },
};

let lang = navigator.language?.toLowerCase().startsWith('vi') ? 'vi' : 'en';
const langBtn = document.getElementById('language');

function render() {
  document.documentElement.lang = lang;
  document.title = lang === 'vi'
    ? 'FCMA — Không gian làm việc kính công nghệ cho Windows 11'
    : 'FCMA — Next-Gen Glass Workspace for Windows 11';
  document.querySelectorAll('[data-i18n]').forEach((el) => {
    const key = el.dataset.i18n;
    if (copy[lang][key]) el.textContent = copy[lang][key];
  });
  langBtn.textContent = lang === 'vi' ? 'English' : 'Tiếng Việt';
}

langBtn.addEventListener('click', () => {
  lang = lang === 'vi' ? 'en' : 'vi';
  render();
});

render();
