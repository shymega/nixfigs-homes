[
  {
    profile = {
      exec = [];
      name = "BFG9k-NIX_default";
      outputs = [
        {
          criteria = "Dell Inc. DELL P2415Q D8VXF0350C4B";
          mode = "3840x2160@30Hz";
          position = "0,0";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "2560x1440@59.95Hz";
          position = "2560,0";
          scale = 1.25;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "BFG9k-NIX_dual_flipgo";
      outputs = [
        {
          criteria = "Dell Inc. DELL P2415Q D8VXF0350C4B";
          mode = "3840x2160@60Hz";
          position = "0,560";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "2560,0";
          scale = 1.5;
          status = "enable";
          transform = "90";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A1 demoset-1";
          mode = "2256x1504@60Hz";
          position = "4000,340";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A2 demoset-1";
          mode = "2256x1504@60Hz";
          position = "4000,1280";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "BFG9k-NIX_dual_flipgo_horizon";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_A L56051794302";
          mode = "1920x1080@60Hz";
          position = "0,840";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_B L56051794302";
          mode = "1920x1080@60Hz";
          position = "1920,0";
          scale = 1.0;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "BFG9k-NIX_viture";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A1 demoset-1";
          mode = "2256x1504@60Hz";
          position = "0,0";
          scale = 1.6;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "90";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A2 demoset-1";
          mode = "2256x1504@60Hz";
          position = "0,0";
          scale = 1.6;
          status = "disable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "work_laptop_default";
      outputs = [
        {
          criteria = "Chimei Innolux Corporation 0x143F*";
          mode = "1920x1200@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "work_laptop_flipgo_horizon";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_A L56051794302";
          mode = "1920x1080@60Hz";
          position = "0,840";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Chimei Innolux Corporation 0x143F*";
          mode = "1920x1200@60Hz";
          position = "1920,720";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_B L56051794302";
          mode = "1920x1080@60Hz";
          position = "3840,0";
          scale = 1.0;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "work_wfh_office_default";
      outputs = [
        {
          criteria = "Dell Inc. DELL P2415Q D8VXF0350C4B";
          mode = "3840x2160@60Hz";
          position = "0,560";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Chimei Innolux Corporation 0x143F*";
          mode = "1920x1200@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "2560,0";
          scale = 1.5;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "work_laptop_viture_wfh_office";
      outputs = [
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "90";
        }
        {
          criteria = "Chimei Innolux Corporation 0x143F*";
          mode = "1920x1200@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "disable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "work_laptop_viture";
      outputs = [
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Chimei Innolux Corporation 0x143F*";
          mode = "1920x1200@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "disable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_single";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_dual";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,1200";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Stargate Technology DP 0x01010101";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_single_wfh_office_default";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "Dell Inc. DELL P2415Q D8VXF0350C4B";
          mode = "3840x2160@60Hz";
          position = "0,560";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "2560,0";
          scale = 1.5;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_dual_wfh_office_default";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "Dell Inc. DELL P2415Q D8VXF0350C4B";
          mode = "3840x2160@60Hz";
          position = "0,560";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Stargate Technology DP 0x01010101";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "2560,0";
          scale = 1.5;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_dual_wfh_office_study";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,1200";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Stargate Technology DP 0x01010101";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "HP Inc. HP E243m 3CQ0290BM5";
          mode = "1920x1080@60Hz";
          position = "1920,660";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_single_flipgo_left";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A1 demoset-1";
          mode = "2256x1504@60Hz";
          position = "0,0";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A2 demoset-1";
          mode = "2256x1504@60Hz";
          position = "0,940";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "1410,680";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_dual_flipgo_left";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A1 demoset-1";
          mode = "2256x1504@60Hz";
          position = "0,260";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A2 demoset-1";
          mode = "2256x1504@60Hz";
          position = "0,1200";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "1410,1200";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Stargate Technology DP 0x01010101";
          mode = "2880x1800@60Hz";
          position = "1410,0";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_dual_flipgo_horizon";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_A L56051794302";
          mode = "1920x1080@60Hz";
          position = "0,660";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "1920,1200";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Stargate Technology DP 0x01010101";
          mode = "2880x1800@60Hz";
          position = "1920,0";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_B L56051794302";
          mode = "1920x1080@60Hz";
          position = "3840,240";
          scale = 1.0;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_single_flipgo_horizon";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_A L56051794302";
          mode = "1920x1080@60Hz";
          position = "0,840";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "1920,720";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_B L56051794302";
          mode = "1920x1080@60Hz";
          position = "3840,0";
          scale = 1.0;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_single_viture";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_dual_viture";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Stargate Technology DP 0x01010101";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_single_viture_wfh_office";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "SENTINEL-NIX_builtin_dual_viture_wfh_office";
      outputs = [
        {
          criteria = "Samsung Display Corp. 0x4166 Unknown";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Stargate Technology DP 0x01010101";
          mode = "2880x1800@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "PRAETOR-NIX_default";
      outputs = [
        {
          criteria = "Japan Display Inc. GPD1001H 0x00000001";
          mode = "2560x1600@60Hz";
          position = "0,0";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "PRAETOR-NIX_wfh_office_default";
      outputs = [
        {
          criteria = "Dell Inc. DELL P2415Q D8VXF0350C4B";
          mode = "3840x2160@60Hz";
          position = "0,560";
          scale = 1.5;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Japan Display Inc. GPD1001H 0x00000001";
          mode = "2560x1600@60Hz";
          position = "0,0";
          scale = 1.6;
          status = "disable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "2560,0";
          scale = 1.5;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "PRAETOR-NIX_viture_wfh_office";
      outputs = [
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "LG Electronics LG Ultra HD 0x0009B7B4";
          mode = "3840x2160@60Hz";
          position = "0,0";
          scale = 1.5;
          status = "disable";
          transform = "90";
        }
        {
          criteria = "Japan Display Inc. GPD1001H 0x00000001";
          mode = "2560x1600@60Hz";
          position = "0,0";
          scale = 1.6;
          status = "disable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "PRAETOR-NIX_viture";
      outputs = [
        {
          criteria = "CVT VITURE 0x88888800";
          mode = "1920x1080@60Hz";
          position = "0,0";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Japan Display Inc. GPD1001H 0x00000001";
          mode = "2560x1600@60Hz";
          position = "0,0";
          scale = 1.6;
          status = "disable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "PRAETOR-NIX_flipgo_left";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A1 demoset-1";
          mode = "2256x1504@60Hz";
          position = "0,0";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo-A2 demoset-1";
          mode = "2256x1504@60Hz";
          position = "0,940";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Japan Display Inc. GPD1001H 0x00000001";
          mode = "2560x1600@60Hz";
          position = "1410,440";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
      ];
    };
  }
  {
    profile = {
      exec = [];
      name = "PRAETOR-NIX_flipgo_horizon";
      outputs = [
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_A L56051794302";
          mode = "1920x1080@60Hz";
          position = "0,840";
          scale = 1.0;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Japan Display Inc. GPD1001H 0x00000001";
          mode = "2560x1600@60Hz";
          position = "1920,920";
          scale = 1.6;
          status = "enable";
          transform = "normal";
        }
        {
          criteria = "Invalid Vendor Codename - RTK FlipGo_B L56051794302";
          mode = "1920x1080@60Hz";
          position = "3520,0";
          scale = 1.0;
          status = "enable";
          transform = "90";
        }
      ];
    };
  }
]
