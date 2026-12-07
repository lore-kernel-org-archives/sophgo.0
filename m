Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623415;
	b=hn2Wkxwx9jmjFq2ronbKkb+TYcdHNiUPqUjBkBZcC5ExUkvF9+FAV+QSqXjaJMtvKk/z
	 LFVhQqpmXMVYZ91Z0enLao2UWjP6Z8dckPG2wtMEOqrM7vUGA0Y/kEYQVCCvMKsHjpkFt
	 j3jlLCxJcjAPwLIhYX0q49NQI/VZvDH/D7zhuq+bLEt+bYtnJ5S3WZFj/ANtFFC7ULoqU
	 PdakJM+veoAZVNuR3sV5fRnm1PRX8werkvTrP2K9CHde/kavRIZp18XemVPKkeHCguS76
	 9ZgvqmMkMt2FIk8QvSkxsukzn/VE5vixdDEBq5xn3uCg+sI6CueYNAtcqV/H5du7fJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TGiIw4cqxvhoSyj+8cn0+Ff9XqnYqEvKlYNUtvwanME=;
	b=f7Y5jqeS56qDqOudbU8TDHEew6YpmSxlLnyOh9kMpkPfQfRursx/kMPgyatZSQEUbzxg
	 IjGXB+UzzqwX3Jh4/BxOO8HFohlm3sqwdNIm8aihez+OlVPILj+cH37zb2hLfyoXWCUZ9
	 tPP6/H+GoSEmBgk0Z7AaOL7wU2GDVF9dO0RDVqPGHXDx74Vbse+CG3vVUCb0ZAs8acOiZ
	 e6dg48l9QE9XMFv2BJ/4DbsQEcmUf24RCdqpG44NvKfptz8gPQJkbf3OTN5H73YtRUpHa
	 iWReK9z86GX5xH+hg8l1wnYSefOx7dVzaDi9ROWkbsemYWpGT2CRofnZpNMENOBsCYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6x3nDoj;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74657606A31D
	for <sophgo@lists.linux.dev>; Mon,  7 Dec 2026 06:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74657606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6x3nDoj
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so289905a91.2
        for <sophgo@lists.linux.dev>; Sun, 06 Dec 2026 22:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623415; x=1797228215; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TGiIw4cqxvhoSyj+8cn0+Ff9XqnYqEvKlYNUtvwanME=;
        b=X6x3nDoj5mUjmp/JPITuInyHveQ4rnCgbT8U2ikLbzqFCX62U9jDCtZCOY58fZ8rGy
         VDotJjdD1eER6xz4JUR80W77Quu2+tbz65vkMKDvB96Nd5obOsxOVn2G0T/EAbus1zdn
         Ku/MXAz5weCdgy4kkKBIv4iAgeY1PZ3fift41ZclVjljMTdINDEylq6V31DVtqVMznfu
         yvmxaWCT0uzEL6CxsVG0tAnZ5D1stdFEKWsElXhZC0eFkT+uUJOuJTxBZmv2TWDabH+b
         c2v3KOra0gCnsNybN1n8mwv6yM8ibG9+f9NON7hhL/MjEBgTh5BgjS+Fl9ecXPrDn1pF
         p5Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623415; x=1797228215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGiIw4cqxvhoSyj+8cn0+Ff9XqnYqEvKlYNUtvwanME=;
        b=RwCCrvSLe1/+hyyLfoNlCLSzkVrTKQYIJ4+UUbVB/NFZeLovUUkSAGPDFk0CAx2H8S
         Vhx9HmNr01La//inemDEP5Ew21gKJct9iFw4asMVeflsQ2t7YpZPW7MtQ0UroZ2k1ftj
         xSN8AQSwy9DeUCfe+o090+FPJHsKH0tnDH31yB4qNM19nx/9LpwtvtxxU3iV4arFYpDe
         hA+WahZrabRRqAm3phAtpjxnDvO5J+bjBdm7ycvWHsTVRDrrpokgrOltzizxR1Kl0avf
         m3afM8J3N6NNF69PEXFDZoT+7PW4hH56F5jEPsfhDPvqie4ECDMdfgOhooRSUgbGUivN
         G2RA==
X-Forwarded-Encrypted: i=1; AL+hErHIhf/wfUHOAklglfSHHIHzlXDYLBCP/PzmlZXVbScSgc1jViIFu0xB99H33N2HJcCR6gOtpiQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHadWb9RuvEkqzlteIXBKtphraAwL0ovA+vpBCappThkhU0fDXT
	sQDG/BnAvTeCX85QbE7qFed3Fq/99XqOVQ29DfdLy5b1knSTwWW58VHe
X-Gm-Gg: AZFdTZfeqZ1VhmXxQ7X7+ZJUvzwXl/hZH7c7TD6bKReLf+RB4Qq6n9uGBO2p/osIy3j
	sSipab2YyKXDnZo257JGc5/yL5G79yvnm5IrvOP9jUsUIHR6QFQd00RTHawxwPB7JjOYP2ffjtl
	gJryErrFJ8pjcrhK4GUdgQ7o4jIojDRzOSto4L2A53Wv2ZEvrVnJP+Bw22YF3vLl5I52tun7IWW
	v2bY9xfRBoLwR6ko/tG/50An+0v5m8ujweB39Gijer0KiJZS9uSJq1ZkFLj4XB/jssmWfrDfvou
	dKfqbVrFjaFjG+vDBm41AawWmSID7SzqGo2L9KvwkEqg5sJ7RA5g9fIMvmhWCKnvtd0nZBSl3RV
	gd3Uv+A/3Z+D/XjNZPVYNBS+5Haf3wdyjemzPzD+gdp+vp8Fpy6L1ruzo9mfy1KZ0dBnHh828h2
	uB07Zpxj9lV+l2UbPe+tZUYtkXp9SN3T+xMZ538kfzDLt6Hg7DsEhzfWDVptVYrsuRONzM7tiF2
	IlekHRZZzZ8dBiJAISpOufdW8KinpDgkQ5fiOiy/8aGb74pKDJLTH/BFtrh9YyQzkeDA1PopQPM
	DrTm7GwfB2e8DZLOtgDqiszc1fHwJuFRBoy9W4tVeAUBuxrFO8GJiwRyImyzI5FYQNvML4Zi6mr
	57Vz5j4XBhEl8
X-Received: by 2002:a17:90b:2791:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b6112abd2amr10486490a91.3.1796623414566;
        Sun, 06 Dec 2026 22:03:34 -0800 (PST)
Received: from chenyou.. ([140.116.78.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65000sm20454218a91.11.2026.12.06.22.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:03:33 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: inochiama@gmail.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sophgo@lists.linux.dev,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH v2] usb: dwc2: Skip HCD PHY setup when a role switch is used
Date: Mon,  7 Dec 2026 14:03:20 +0800
Message-ID: <20261207060320.56248-1-chenyou910331@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a USB role switch is registered, dwc2_drd_init() sets the PHY mode
according to the default role. Later in probe, dwc2_hcd_init() calls
usb_add_hcd(), which sets the same PHY to host mode unconditionally.
This overrides the role chosen at boot.

With role-switch-default-mode = "peripheral", the controller is forced
into device mode while the PHY is left in host mode, so the gadget is
never enumerated by the remote host:

  phy phy-3000000.syscon:phy@48.0: set mode 6    <- dwc2_drd_init()
  phy phy-3000000.syscon:phy@48.0: set mode 5    <- usb_add_hcd()
  phy phy-3000000.syscon:phy@48.0: set mode 1    <- usb_add_hcd()

Set skip_phy_initialization when a role switch is registered and dwc2
has a generic PHY of its own, so that the DRD code is the only place
that sets the PHY mode. dwc2_lowlevel_hw_enable() has already
initialized and powered on that PHY earlier in probe. The chipidea
driver does the same when it manages the PHY itself.

This relies on "usb: dwc2: drd: Sync the generic PHY mode with role
requests", which makes the DRD code call phy_set_mode(). Without that
change, nothing would set the PHY mode any more.

Tested on a Milk-V Duo 256M (SG2002). The register below is the PHY
control register at 0x03000048, where 0x3c0 forces device mode and 0x142
forces host mode with VBUS on.

With role-switch-default-mode = "peripheral", connected to a PC:

  - Before: "set mode" 6, 5, 1 and register 0x142 after boot. The PC did
    not see the gadget until the role was switched to host and back to
    device through sysfs.
  - After: only "set mode" 6 and register 0x3c0. The PC enumerated the
    gadget (0525:a4a2) at boot, at high speed. In three rounds of
    switching to host and back to device, the register followed the role
    and the gadget was configured again each time.

With this change and a hub with a USB stick attached:

  - role-switch-default-mode = "host": only "set mode" 1 and register
    0x142. Both devices enumerated at high speed at boot, and they were
    enumerated again after each of two rounds of switching to device and
    back to host.
  - dr_mode = "host" without a role switch: still "set mode" 5, 1 and
    register 0x142, so the HCD core sets up the PHY as before. Both
    devices enumerated at high speed.

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
---

Notes:
    This applies on top of Inochi's "[PATCH v2 0/3] usb: dwc2: Add USB DRD
    support on CV1800 Series SoC" [1], which is not merged yet. Greg, please
    do not apply it before that series.
    
    Thinh, Inochi asked for a check by someone who knows dwc2 [2], since
    this changes who controls the PHY. With the flag set, the HCD core no
    longer initializes, powers, suspends or calibrates the PHY, and dwc2
    alone does it. Do you see a case where dwc2 depends on the HCD core for
    that?
    
    The in-tree boards I found that use dwc2 with usb-role-switch, besides
    the Sophgo ones, are stm32mp135f-dk, stm32mp15xx-dkx and
    stm32mp153c-lxa-fairytux2. Their PHY driver, phy-stm32-usbphyc, has no
    .set_mode and no .calibrate. I do not have these boards, and I have not
    tested system suspend.
    
    My mails on v1 spoke of a future v2 of Inochi's series. That was my
    mistake, v2 had already been posted, with the is_host check fixed.
    
    Changes in v2:
    - Only skip when dwc2 has a generic PHY (hsotg->phy).
    - State the dependency on Inochi's series in the commit message.
    - Move Signed-off-by above the "---" line.
    - Rebase on usb-next plus v2 of Inochi's series, and test again.
    
    v1: https://lore.kernel.org/all/20261130144132.619573-1-chenyou910331@gmail.com/
    
    [1] https://lore.kernel.org/all/20261111055628.183891-1-inochiama@gmail.com/
    [2] https://lore.kernel.org/all/aw5r2RUIMrAfGTo9@inochi.infowork/

 drivers/usb/dwc2/hcd.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index b2ad1313dbc7..805d8338c8e6 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -5334,6 +5334,16 @@ int dwc2_hcd_init(struct dwc2_hsotg *hsotg)
 	if (!IS_ERR_OR_NULL(hsotg->uphy))
 		otg_set_host(hsotg->uphy->otg, &hcd->self);
 
+	/*
+	 * With a role switch, the PHY mode is set by the dwc2 DRD code
+	 * according to the role. Without this flag, usb_add_hcd() would
+	 * set the PHY to host mode and override the role chosen at boot.
+	 * Skipping is safe because dwc2_lowlevel_hw_enable() already
+	 * initializes and powers on the PHY.
+	 */
+	if (hsotg->role_sw && hsotg->phy)
+		hcd->skip_phy_initialization = 1;
+
 	/*
 	 * Finish generic HCD initialization and start the HCD. This function
 	 * allocates the DMA buffer pool, registers the USB bus, requests the

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
prerequisite-patch-id: 6bab4be78d6dbda3f88f103c853ba1f57ae2b1db
prerequisite-patch-id: 1d67aff0f127cd00f4dd9860be35c09380f848dd
prerequisite-patch-id: 8b1a018657023c38502c0d303100176f21318517
-- 
2.43.0

