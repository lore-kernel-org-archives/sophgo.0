Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221017;
	b=3sJhS+CWtJvOwKNSftiOiEM5a1tvpVHemgyQQ0J3QWiNvfTxOydYD8GQIeN+XZVOgH4U
	 Z/XKkp13jFONqlyld2s4EL91Gsf0JrE/Tqoa6Pl+eM1Tcs5io8h/efqxoVk9HoFWv91RB
	 cwWWZjgJTWQTG8CwOxO6whn11MrGTeFhihdQBGmDhb6BUDySnzWuxqLAYGWfFk8GUloMi
	 6OeFr/dPlL7Ci1rvzc/m9k5YnJX+THCMyHk7rcWzr26gDiV7v5VtGxQjDn+yN55Cu+YSH
	 mOLblLP+wWFWkiJekqjPFxWj5i7lLKReEy5ZX2NDcf+SFGxhZ6UDA11OFBXnNbyJ1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221017;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=NGcgXEGvnfcRQBDL4Bp3Zr9jDQGjwTIAZvProHsD2m0=;
	b=3Wgd3H/nBl70jjFB6KjIdCLcA0A6aq8x8zmhkmw/KP/it8ahQg+VD8tiQ+iMLKXv7mzQ
	 gQfFzESozOhZhLaeJ8IBw6VMYhQkCUlh30GTlt8gipe74KMA7VEotPRqKMSK9VioStyM9
	 c2/9dEbJRlubmB3A1/bNOqfhKVAxwYPtDJ4S7kWxhGidyH8qMXYO9wrX2OVU8lDmZEQwo
	 fYhiJr4M36W64VyhgDjuuHkYbA7izMyZqDx+KeFCB6BdtNRDs1d1hsxqYrpQs68o21bTJ
	 6jpTzl1H3nc7/qAA6gu86na029ozozkh4yZQBCz5sh1MeTcqCdKt31D6iRkPC4vQYEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=k8SYgvDP;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E613606A31F
	for <sophgo@lists.linux.dev>; Fri, 25 Dec 2026 17:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E613606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=k8SYgvDP
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jwtY86wHbzMls0;
	Fri, 25 Dec 2026 18:50:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798221005;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=NGcgXEGvnfcRQBDL4Bp3Zr9jDQGjwTIAZvProHsD2m0=;
	b=k8SYgvDPT395wGakcApmJ4CesM+6BA1PTCL/HaumbJywpaJhktOYtHAeoxUWHoezDcTirj
	heXI0rG9EIRL18mQ9r+6rj+qQY9znW437UUFfZBHeKD3elwX3OBXsmAltmkAN4XtRukLf9
	Yk8wi7w601O9vVgIinK3pFSd36n1R4haziOY9fQzKd775vU+jNjXptcl5zVMR+MthV+8yO
	UGwBaGqbWEgBKPaSD28pledfMo6xBXv29F/Nkg+C7ilfWuw/6jOCj8uRLYBH3PRddRG19W
	j2D3fi+/g67j2WIqSDSyQVwNqZjPUeb+FEKLjIWiCYaNUTVf6cXYJVBGleaqAQ==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Subject: [PATCH 0/2] Fix Milk-V Duo S pin power-source voltages
Date: Sat, 26 Dec 2026 01:49:39 +0800
Message-Id: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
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
X-B4-Tracking: v=1; b=H4sIALOsLmsC/yXMQQ6CMBBA0auQWTtJGYtSr2JcQDvFcQGkQ40J4
 e4WWL7F/ysoJ2GFR7VC4q+oTGNBfanAv7txYJRQDGToVhNdsbeoAxljMORJMXdpsRjbxjobfXD
 uDiWdE0f5Hdvn67Tm/sN+2V+wbX+iIs34eAAAAA==
X-Change-ID: 20261223-b4-sg2000-duos-uart4-f85494fcd997
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220997; l=1874;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=oSQh17mNAXs9M1UlJb50EzMovigW0Zi/zXvJEkHNOV8=;
 b=CLct2pAYpQvNZBG8UDmVb3o9wFanKeGmVu7DacsKLipCSvY+bhFjtOk7k/qW9sLdzNcH7kKpN
 IskXSyvpVdMAtAK0deqVsovQS5TcSisFXWSCC2lfiiRIFcCQDUsxrZD
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: bq4nbms5pgzrs3addew5kgcbbi49ndc1
X-MBO-RS-ID: 685e9c8c043aecadd48

Update the power-source values for emmc_cfg, i2c4_cfg, and uart4_cfg
in both the riscv and arm64 Milk-V Duo S devicetrees based on the
Milk-V Duo S v1.1 schematic [1], where VDDIO_EMMC and VDDIO_VIVO are
supplied at 3.3 V and VDDIO_RTC is a 1.8 V-only domain.

Tested on a Milk-V Duo S running Linux v7.4.

Before the fix, 4300000.mmc fails to bind to sdhci-dwcmshc and
pinconf-pins reports 1800 on the i2c4 pins and 3300 on the uart4 pins:

  # ls /sys/class/mmc_host
  mmc0  mmc2
  # dmesg | grep mmc
  [    1.753380] mmc0: SDHCI controller on 4310000.mmc [4310000.mmc] using ADMA 64-bit
  [    2.209364] mmc2: SDHCI controller on 4320000.mmc [4320000.mmc] using ADMA 64-bit

After the fix, 4300000.mmc binds and registers mmc1, and pinconf-pins
reports 3300 on the eMMC and i2c4 pins and 1800 on the uart4 pins:

  # ls /sys/class/mmc_host
  mmc0  mmc1  mmc2
  # dmesg | grep mmc
  [    1.750284] mmc0: SDHCI controller on 4310000.mmc [4310000.mmc] using ADMA 64-bit
  [    1.752003] mmc1: SDHCI controller on 4300000.mmc [4300000.mmc] using ADMA 64-bit
  [    1.878043] mmc1: Failed to initialize a non-removable card
  [    2.226762] mmc2: SDHCI controller on 4320000.mmc [4320000.mmc] using ADMA 64-bit

[1] https://github.com/milkv-duo/duo-files/blob/main/duo-s/hardware/duo_s_SCH_v1.1.pdf

---
Shuwei Wu (2):
      riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin power-source voltages
      arm64: dts: sophgo: sg2000-milkv-duo-s: Fix pin power-source voltages

 arch/arm64/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 2 files changed, 14 insertions(+), 14 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261223-b4-sg2000-duos-uart4-f85494fcd997

Best regards,
--  
Shuwei Wu <shuwei.wu@mailbox.org>

