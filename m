Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136159;
	b=pIwkm8eQbBAPjTh2DtIjTijoNI1ZheLxESM9Dsq+e8tJaqFmS2mQ2cro8c/zV+4R+2OW
	 IEgzQwQ65SR8G95KdH62k/cIzTkKys7gdjvheg4Bd9oFyAp5o2OZ221AyUyYy48Rin6cW
	 pS3RbWdoIWVSEhYM8OOvwLkJU5dnWOw5o7zg6Sg1unjfIOGJ5gSxfTzYaAvF2GLGNR8A/
	 kYT21uINqqdaLSpFObrc2NVlJu2FA0N5RNomH0fA3Zyp/XDGv/fvmusDZ62QoNMi87Tsk
	 USbEQSua/X6YvSL5X/SredswMOlY35aM+WBv7748tvGT0vbIDujy6YYqrajuGFinrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=oCx1kxRktGgEi/XO2Cfdy01CZLjnvqs+Nm6tKMu8yU0=;
	b=UbvwDwqbVAiwoQfiq17SOeItgU7jCLvmXdnUmiROYxBQJW9NxmwfTs5AAZTOQm/soZni
	 SH5GmTG2RgXQSIz8+0rUggXrUTJWGkPNUj/KGXeolxzjW1c91yrAIX7zokbQ9/5mMelHH
	 kWo1ltycaHo3DzyWubybX9I1Qn+YNKKwU+87L0aeW604Lmb9LCR3Cb0Jp0Mbc3nccYNY/
	 FIwVTwmc18e9kjRJDBxlYCpeefLBwcAVmH4JYth87XOPp8icPofSvspVPDRqPNcFTZMTX
	 YOyPfpy4Av04+IlBwJ9wqCB79uOuFDiBSp5SUJ/n/sZp9sxQQe719lhUB1xzr77B0nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IusBLs4C;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57B8606A33A
	for <sophgo@lists.linux.dev>; Tue,  1 Dec 2026 14:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57B8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IusBLs4C
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99e0d9b3438so2734658241.0
        for <sophgo@lists.linux.dev>; Tue, 01 Dec 2026 06:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136157; x=1796740957; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oCx1kxRktGgEi/XO2Cfdy01CZLjnvqs+Nm6tKMu8yU0=;
        b=IusBLs4CpobSLiVdKXLt2bPT6ndP5jFegezSOwJqbDTVZCBuaCWsBcoZk9epIWKTVN
         HZKM6OMzHNZfZ9yrMSBMVgTWXWlDAkFOHiUsQ3rwdZVxWQUb1pOwchhHSauMls+mT4XA
         defpH9PQvcLx05xxc3IsTU/lMW+mHkdxy/ePf0pC189x6VOYH3lSZG8vhc1pkIDdh/Up
         zwvEvn1FhFdZq0WOq+h9QsZ4/6a6TVr//KqGaKTwPgSxyGwDByUJxblQ3nk7vDD4Iuw5
         rXgHDvF79GcmIwsM/D4RWva5f4gpMH/eIsYgIbDt4WjdRmA1qs3aZjaFfRgwWbf6oQYF
         6A7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136157; x=1796740957;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oCx1kxRktGgEi/XO2Cfdy01CZLjnvqs+Nm6tKMu8yU0=;
        b=y0LpeniVdcsmMl2KRtN+Rl9Zwv+CAaAjGaEFwsPr5YgH4Tuf8lOK32Wk+dPwby+FxX
         cmfWEB6Fbskw0TIzBXOrpEKsX24BO0bAxFP8ENx5rWebs5DYPyavAlgUdenNzT3zi1cK
         FcUUN0emSf2QKoiy6xQdcYWxvjVa7tRKlUsjTcADwnd6ohPeTvsn10Pwd3HvE4/RYT1z
         6rSF3g9pMtJdwGxBxTaPDTKIqa4CArBYnMqbK1Ij8TVF++7kJdSXXbTMBFIctJkSeXIg
         6OHFEF64yRRTeYfi9XmBbHtGSzpUbGvjWw1YUuRR/Rhf8JIN5I/aIFLTHaHB9Mhnwase
         vPRw==
X-Forwarded-Encrypted: i=1; AL+hErE7z7PcA5w2eYLxwHM+S1CG/CNn9a3P83PjbHzOiq8BpTkvlJN0lm8XmXWWXB0KC4onDVXOCWA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ssJj+B5MzrUT+jnEVwc1Ujeb9fkE6grhuuT/fefUBsb5XcyME
	eG6zA0w/I69pu+j4sqcrh80ct5ak+EzMVGOqGEmktnIiNXyvI3VEyKCiWz+mEh6lN+4=
X-Gm-Gg: AZFdTZcC6H0mt6Zmf79a/s0vZei1nZZFNJq7XfD1LksVzLCUHOMqkYWNc9DuauGMuyR
	ckAaIPIg8jkEiN1EnfN4zF8IZ0shha2Rvq6Ud6Mng5ISOPIe6WEf8zjENldfIjvSzQuxjQtTwa0
	SI7rJ2Ylf5reD/TKhoi+XdbeOwhEwvDpnUE9Het0to8TFaVUCJBFGUHo/zn5DYyBpsJbgAMvh6P
	pT3wU7S8lcCboPr/gIx8XbGH6jz6mptchpksyX9Y0nUAZOW+rOiJTPaqLv5zP9l/x6kwzON1Qap
	sPlmRPSqggaA62nIGetIwDlXLk1NRRXw8DyKULIK7QO3mEwjMx0w0hNdis4cH3AuGLeC0IoWtDH
	q4KKO4CG0MVuQMjJQg8xt/+OvyLbJ4VxSUfQoyXRu3dFo2GG7ZC+u8NN7E1lyIgnP1lDsGR+jIb
	HH90QRLU8X029GQ+4+N7bBRqSu5Rj8wuXyYE2cM6am03DOohN3azQL1ex+fUYHQk3/jATUzjGAu
	bxi4YQu9uYHL7ly5WWt0aq0iQNVvOBo04ANM3yiBliRAiCwNspfTLGOgD6AjGPBc280eI92uolH
	g6UIvEfm15fMm6Wnmr6jP1bD9OzKK9NOSug36dXGWmNMhk2c4TFxpfTccddNXzG5tmYzWWM0BS3
	01DH5lyVP0qs=
X-Received: by 2002:a05:6102:3f13:b0:7c3:9a36:bbda with SMTP id ada2fe7eead31-7d72b368b75mr23438837137.5.1796136156607;
        Tue, 01 Dec 2026 06:42:36 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:36 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Subject: [PATCH v2 0/3] Add PWM support for the Sophgo CV1800B
Date: Tue, 01 Dec 2026 11:41:39 -0300
Message-Id: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAKPcDmsC/12NwQ6CMBAFf4Xs2Zq2IEVP/ofhQMsiq0BJC1VC+
 HcBPXmcZN68GTw6Qg+XaAaHgTzZbgV5iMDURXdHRuXKILlMheAJa6l5BlaOlvWvliWy0kZmmqf
 nGNZN77Ci99675V/2o36gGbbIZtTkB+um/TCIzfu1hfprB8E4iyuhshSLk9LqqoupIe3waGwL+
 bIsH5Swm7C/AAAA
X-Change-ID: 20261104-milkv-duo-pwm-42fbc28b0693
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2

This series adds support for the PWM controller of the Sophgo CV1800B,
the SoC used on the Milk-V Duo. The same block is also found on the
CV181x and SG200x, which share cv180x.dtsi.

The CV1800B has four PWM controller instances at 0x03060000, 0x03061000,
0x03062000 and 0x03063000, each with four channels, for 16 outputs in
total. The register layout is derived from the controller already
supported by drivers/pwm/pwm-sophgo-sg2042.c, so instead of adding a
separate driver the new SoC is handled by a new chip_data variant in that
driver, as suggested during the review of the previous submissions [1].

Compared to the SG2044, the CV1800B differs in these points:

 - PERIOD and HLPERIOD are 30 bits wide and PERIOD must be strictly
   greater than HLPERIOD. A 100% duty cycle is therefore not
   representable, and the period must be at least two input clock cycles.
 - POLARITY has the opposite meaning: with bit 0, HLPERIOD counts the low
   part of the period and the pin idles low; with bit 1, HLPERIOD counts
   the high part and the pin idles high.
 - A POLARITY change takes effect immediately, even while the channel is
   running, and does not need PWMUPDATE.
 - HLPERIOD/PERIOD written while the channel is running are only latched
   on a 0 -> 1 transition of PWMUPDATE. Toggling PWMSTART must not be used
   for that, as it restarts the counter.
 - When the counter is stopped the pin is parked at the level selected by
   POLARITY; emitting the inactive level would require changing POLARITY, so
   the driver switches the pin to input mode while the channel is disabled.

Patch 1 extends the DT binding, patch 2 adds the CV1800B variant to the
driver and updates the Kconfig help text, and patch 3 adds the
controller nodes to the shared cv180x.dtsi.

The hardware behaviour described above was verified on a Milk-V Duo with
a logic analyzer (GP4 routed to PWM, i.e. pwm1 channel 1), at 1 kHz/25%
and at 0.5 Hz: polarity mapping, PWMUPDATE latching with a running
channel, and the pin state of a disabled channel.

This follows the earlier CV1800B PWM submissions by Jingbao Qiu (v1-v7)
and Thomas Bonnefille (v8).

[1] https://lore.kernel.org/lkml/20250509-pwm_sophgo-v8-0-cfaebeb8ee17@bootlin.com/

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v2:
- Added myself as MODULE_AUTHOR, as suggested.
- Added review-by and acked-by to commit description.
- Link to v1: https://patch.msgid.link/20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com

---
Hiago De Franco (3):
      dt-bindings: pwm: sophgo: add PWM controller for CV1800B
      pwm: sophgo-sg2042: add support for CV1800B
      riscv: dts: sophgo: cv180x: add PWM controller nodes

 .../devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml |   3 +-
 arch/riscv/boot/dts/sophgo/cv180x.dtsi             |  40 ++++
 drivers/pwm/Kconfig                                |   7 +-
 drivers/pwm/pwm-sophgo-sg2042.c                    | 202 ++++++++++++++++++++-
 4 files changed, 242 insertions(+), 10 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261104-milkv-duo-pwm-42fbc28b0693

Best regards,
-- 
Hiago

