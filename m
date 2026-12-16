Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405166;
	b=ydnKog2tpr1FoEJxDtbP17kJUxekinga3Vf0/LlJ04MOzCc5sNbhFqkLfcfMkH9D9WPL
	 KeD5+Jn2UoasqlgD6/13gb5/xuMsIO/3pNXHPdU1JLEq2RYK3lEGX0Xd6QH0nc6zc1Acr
	 4obCeXRJj1YSmm3+1Wu2axtGIWxcsK46yT1DZiJqqglp79392KciSm05ZvTmDBsrWwmpL
	 CCN3SuDH/AiQuDXD3UmhH4CAClZIPmhlkLoBOJckNKAQFBmYaVpYZ21F3vbyyj9c2/3gD
	 WUCc6qBrrxleW4BMcB7MOs4mt5unYqZzkBuScybQ8ZxW0Kms5dnnbPEbYTxG3vu428g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
	b=YnkxuzGsW5dgy1H6dkY26slPEoL8VeR9ke2f9/nnULSiX6JGde+1P83ar7+W+fHrDm5m
	 4dxAVGlq54CkH2IfmogE4kPkhiXMPiTFC8G8QCtBOhfSBCUkWM39gV4MwL8kOIysbnNFL
	 s6sUe/ebrrP4az9dhljmZeF7ES5Q/je13ln4OOSZJ4dHqmhqCHGko9JBtLCQ7Wpng+nTz
	 eqhl7wd8rkXQMB2DRvwBekvKtOIpGu3eH5KcHnoPlSHqCEqppv0HYmEEJKGPE6vBwoz5C
	 0VatMRuaNXRZYhozbzbI/7C/51PXwbwwsbyU+OcskZuKNUOsDepesITux04+ghydsfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iOG9cHHF;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F3B606A320
	for <sophgo@lists.linux.dev>; Wed, 16 Dec 2026 07:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F3B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iOG9cHHF
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1595254c88.1
        for <sophgo@lists.linux.dev>; Tue, 15 Dec 2026 23:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405165; x=1798009965; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
        b=iOG9cHHFDpnZwgPUm8/Hxy90zx8i8HuegwwRTHAL+mT4hO5zHDsUnBOAlbrtRSEHue
         uZ2LLGxAlGe+LSktAUcV+5EkfvMJPBOWN9bacqQO/xKyvhOIXxnIFaVZ1zdGa7iXJ8l6
         J8m89z1NDjDuyDGS55Md9pZqmNTJrehDuV3HI53yWvUKolmH5ZYt4455m+xUkQCsEYHE
         jDi5Ni92/Mi28ibX1chCNL5nPsDY1iUuJ5P9MUj4N5OaGgI33pE4AmF7eypN9ScOWDhO
         /wEXBPaq2fDPciluZgnBkqgClILTPoSz6hbFL6/14sbnobW+wmBCsRCvWAw7DxMXHf6C
         cRcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405165; x=1798009965;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
        b=pCMG+HKcJGZaFAJ5nMZCpf7oXOolyr5QeIk5SuYOEYt3EWSJqfkO1l516Sj0X2hHyp
         YFfxZeUxCSukD22Wo7/CPGqJ9Az9cceNM5SaOUyf3OilH630XWL2SRBAC7h191Dvgia7
         O2fTFHwDM2g4xoIzvM1hxE+6FR1kEDr4NleZRSA2HXt98qGjof+erxsrtQy5T1OS+9DD
         53BxYYUirlbMdaQubRIgrUfDFjm887YEQ/I20i5d20b+AFWN3LzWU5AxUmXHsonT1Az/
         b5eH/QN8lLniryogYFiCUtjbyUWeu+dLqWBkBpSD9Ic2wCDdQ6R3XhwXF0v6AWv+vw0Q
         hg4w==
X-Forwarded-Encrypted: i=1; AL+hErGmusomoju96+H4/ShJiS0ThS/tfJBGL7BM/17PoisZaAcJssbUflhJj8WfMQdpI81Je5eR7p4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEu4hQt4LfmcYoF7RFEPJ3eYECLx5zMRJRhjDiSJJXB5b8Rf9tB
	8O4x1DOEpezw0ff6OhHXxMEDBUtwsh8zG4gjVxwy/8YZyq4RnCaohOmj
X-Gm-Gg: AZFdTZf3rzQMzCHNqI9kG3hFxtPX0YMmLJ7nBVB/j0ZIlr1XO0u2ovsW8q9P3tXWboj
	pFP0qJc8BbkxTf+TMc3Oh4dY4sVBLMlPqpOnoGvAoJVzRd2LUC1oNoxbobZEHmwXoTCfJsOOtgd
	HnWuiNzDDKefZpvtMvK6AILtfd6bYoTXdug6Aoryu16qnl/IxrHfY59sC8ylyXoUf1VHdnTD5zh
	jhJ7eK067Wa5mWePkQiZQVXwn5OxMwDYkR7jtBK9Mc3T+QJEDRNoYsS48LOUKFl4/Itw5VCdB2Q
	67nEZmDz4HC59hf8nPw14cO0E+xMa/l0R99uA6LFrLjV97wXBddrnTvH8TLH9NjJMf4EyCq23I2
	HhRTHbTj8wTnfUfy9NHX91OofTSJvSUcYu8Fy1HyzVTzlQpZ+Wg9FJBGc3ArO5VrHCB0ftWfzFB
	ywnmZ20BguqsbRc6HTPDJUU39H6w23Wvevy2lgkSj08nP41Q+Kicr9JGZbAknh5+EZczyyK9pMk
	YcyIpSqzraxWI1taRjJDwMfavoqWaN1/xHfdru0gQcv61sVHNHOjgqJh4CUWKArfSQkhHLeNG6v
	sIUDSMHErJ/yHI77Whc4VWqC/SfV6/5V5Xh3oNbcsMDcEB2Ka3D8AqqsxvpMTPiKlQ==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:7fa4:6976 with SMTP id a92af1059eb24-1b8e1d60a40mr1435322c88.0.1797405165187;
        Tue, 15 Dec 2026 23:12:45 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f0:1d0f::2e5:65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm9304470c88.11.2026.12.15.23.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:12:44 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Wed, 16 Dec 2026 15:12:36 +0800
Subject: [PATCH] riscv: dts: sophgo: cv18xx: fix swapped core and bus
 clocks on mmc nodes
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-sophgo-dts-cv18xx-mmc-clocks-v1-1-61a82cafb181@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MSwqEMAwA0KuErA1Mu3CcXmWYRU2jBj+VRqQg3
 l2Yd4B3oUlRMQxwYZFTTfOGAVwDyFPcRiFNGAD9y7fOu5Ys79OYKR1GfLquVlpXJl4yz0YSY+I
 0+P796bAB3IsMWv/993ffD+TZgSZuAAAA
X-Change-ID: 20261216-sophgo-dts-cv18xx-mmc-clocks-eaadcdf2b798
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-riscv@lists.infradead.org, stable@vger.kernel.org, 
 Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3

In drivers/mmc/host/sdhci-of-dwcmshc.c, the "core" clock is used as the
SDHCI card base clock (pltfm_host->clk) to compute clock dividers, while
the "bus" clock is the AXI/AHB bus interface clock (priv->bus_clk), as
already done in sg2042.dtsi and sg2044.dtsi.

The sdhci0, sdhci1, and emmc nodes in cv180x.dtsi and cv181x.dtsi had
their "core" and "bus" clocks swapped, passing the 300 MHz AXI4 bus
clock as "core" and the actual card clock (CLK_SD0/CLK_SD1/CLK_EMMC,
which defaults to 100 MHz) as "bus". As a result, sdhci_set_clock()
calculated dividers against 300 MHz instead of 100 MHz, causing the real
card clock to run at one third of the requested frequency (e.g. 8.33 MHz
instead of 25 MHz).

Swap the clocks on sdhci0, sdhci1, and emmc so that "core" refers to
the card clock and "bus" refers to the AXI4 bus clock.

Fixes: 886776ca23f2 ("riscv: dts: sophgo: use real clock for sdhci")
Fixes: 06133f48a871 ("riscv: dts: sophgo: Add sdio configuration for Huashan Pi")
Fixes: b5cf65cc0fd0 ("riscv: dts: sophgo: Add emmc support for Huashan Pi")
Cc: stable@vger.kernel.org
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 8 ++++----
 arch/riscv/boot/dts/sophgo/cv181x.dtsi | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e..538bbacdf9a1 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -400,8 +400,8 @@ sdhci0: mmc@4310000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4310000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(20) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_SD0>,
-				 <&clk CLK_SD0>;
+			clocks = <&clk CLK_SD0>,
+				 <&clk CLK_AXI4_SD0>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};
@@ -410,8 +410,8 @@ sdhci1: mmc@4320000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4320000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(22) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_SD1>,
-				 <&clk CLK_SD1>;
+			clocks = <&clk CLK_SD1>,
+				 <&clk CLK_AXI4_SD1>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};
diff --git a/arch/riscv/boot/dts/sophgo/cv181x.dtsi b/arch/riscv/boot/dts/sophgo/cv181x.dtsi
index bbdb30653e9a..f19e1fd08b19 100644
--- a/arch/riscv/boot/dts/sophgo/cv181x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv181x.dtsi
@@ -12,8 +12,8 @@ emmc: mmc@4300000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4300000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(18) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_EMMC>,
-				 <&clk CLK_EMMC>;
+			clocks = <&clk CLK_EMMC>,
+				 <&clk CLK_AXI4_EMMC>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sophgo-dts-cv18xx-mmc-clocks-eaadcdf2b798

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>

