Name:           codex-usage-widget
Version:        %{widget_version}
Release:        1
Summary:        Desktop widget for local Codex usage limits
License:        LicenseRef-NotSpecified
URL:            https://github.com/blakkguard/codex-usage-monitor-qt
Source0:        %{name}-%{version}.tar.gz
BuildArch:      noarch
Requires:       python3 >= 3.10
Requires:       python3-pyside6 >= 6.8
Requires:       qt6-qtbase-gui
Requires:       qt6-qtsvg

%description
Displays the five-hour and weekly Codex usage windows and the most recently
active interactive thread from local Codex data.

%prep
%setup -q

%install
./packaging/install-files.sh "%{buildroot}"

%files
%{_bindir}/%{name}
%{_prefix}/lib/%{name}/
%{_datadir}/applications/%{name}.desktop
%{_datadir}/icons/hicolor/scalable/apps/%{name}.svg
