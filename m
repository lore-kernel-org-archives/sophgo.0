Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405154;
	b=ifiOLg7rt2516Fr7sidcM7EcndUYhufHuvIz/Q4lsufrxzkXVQqnjJWOjyxAcmh6rkho
	 gMp1ytWBGIiLAIvkheo9mrljKvfSK6Y+SqwkxtK3hZlnxzGZ4fgQSsSxvdjJR7Nr/q4yZ
	 BrH1KUWrDQylGTYWU7vH/NVJdAIcmr/74CZNx7S/wDqpP8mFl5dIIXQBB+B6pvgDgAhTR
	 gP+UJQDebuALC5pSlA4ZSQtWqDoDfVM4MfnD4XyPu7vc0o+Hc85u1lGF4YG8tHNDU9P8s
	 VZJpMsdQWhs0bwD+1BFPMSLQJ63fpRWdfsDXi2j1sRfIYxWa5cCmaWpm0PqtIsBuhxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
	b=mJqR3D0eQwe4niz2WBjySKS6yTpGxg7NC3UClqioW65pGN+G0ayTSiuuuXwCXWV/8Qh4
	 AmoS4lDCGkuuasoTSxonHABuJmn1vpMPDPKfQB3KX2+9NcqtFtdb/aVABw8wa/gL/D27A
	 6KLuxeRXIlkdeeHuP8mfxbxTCajyHaZyivuOCJaQtgJVuw5OM2h7Uvuxpjev68/oM0SUa
	 4KqjVyW4oxWqRms164FqGNATvmuG8qjCcqGSkiubNqV6lPNp56JQIKhVC0gTv8ZYUlgtS
	 xSChiFF+D0g4/7+i7F3rC9ALQc701YrW/Bx9Xa5mphCit5BHXVmUUSSgscRvJQQp6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="teY//FEK";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DFF606A320
	for <sophgo@lists.linux.dev>; Wed, 16 Dec 2026 07:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DFF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teY//FEK
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so4339676eec.1
        for <sophgo@lists.linux.dev>; Tue, 15 Dec 2026 23:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405153; x=1798009953; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
        b=teY//FEKtC4HqijwlLyqQp/2S5hh0MHTJMq7v0qqORkAthFroDozhnupzeWfI5Bano
         zlWpKQi6Fz4Ups6pi/VY3zRw5Ggk8v/tHiN0MCqazwvphRBHgFtYAFJSG+6mwFZ3yNc9
         CiiUMEpCyihBf+K8K7yEXDVav99DUz9sjZY2nZT+1TAdOJBlpDpFb844hWKpW25StBQB
         LhNHViXRmpKUrN1Opjc16C90YZqqp2N/EluUdHC8Z4GyQu+pmdpnnxZwCUmAf29hoL2e
         xW2Bks64y+qPYMw14A9qA4uBd8dOOkXJg5zd0q8MLnO3hQ9+BlK8CKb/NDw7kjcPHTvO
         ZTow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405153; x=1798009953;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
        b=er/1fQdpN4lyZFFbCUXkPyPzfDzMogPSfpST7osfPUiFxtRu3HnPD6Uk7P0Ox3Mf1W
         lw5mS6TE+Sw04t9Vc9cxro/bOb/BudtRRm4PV/Gpv8KIUGYVS79mHaLWbM+PgkGQykdI
         dgD7uCDL/3RcKYrOz2zPzEltyTZvJz67FeIenx17glYqK1KmJeuQ3rJ+s5Oc8in8m4Bs
         Q5IFBqYYe5iae3cw46U2XKzFW+eU0yWtRVLuu+5uv/TBoNTekeKqXCL2YIlY/uJZRKPK
         nVHKOXJNtgbKHIul/QlOTjbbiphOBb5QetdhcXoS43w8YxXhQwJV3rIK3dh3YJmgsIJq
         GDYw==
X-Forwarded-Encrypted: i=1; AL+hErHD/AqcNlMi65aHQmHWfuIm6nhu0UOh5ESuMXOrYzeJfJyhm0DnJIv6Wz1SbfmHzpLXex31K0I=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHsJ0xf95PPfTrxdqUuph7xEBJrDMgw5+/cyXYncbuMN7+BDSx
	WQTxX89VNxpbQJ9pCOj1IIwgcBYXJdwbGPIBUo9ol8AebJ157GIOB9cA
X-Gm-Gg: AZFdTZcRZai9pb/x+L0JKbNobTSyp3npflKGndvzvBqglyw68N1BEFeRFgsjgGUhlDO
	JukGb8+x0MjKAX/BBxP/rj3QrmSTiyYhGaA4zokUAsJgVUJbZXlnRv/MgSbNF2CamuIPjTZhxtl
	Mo4d4EH6PfCVQCxncqoSsL4EL/fdj1qcztPeayzWIvHZ0jLVJ7zkpGgfU9P3u18HIKZUzPzI5i3
	NU/461v7SAFi88eQ3QXHyqRnqU21L3/r+cNmBMXV8xEZJMbEr3A8/HcsNeXTtmP2+J8VVsYXioY
	fHzaWmq6RN7tU3KcrrKaWUfOob208xgwh0YO/YABKGxm5AxUiQO4sJWZMYzPUK0VqK2kxXLlSe+
	BO19MXou3waMtCIp9YvVxW4O6L3ondC903eQmEpny0X/A1JKuV6Kpss6ysQteYNnwfAchxGVh1E
	dlFkXBG9JgTsgLtJZHfvZwpiAswn6osQoL75Ou8Mz0C0ATOWXStYl+TI/J9LfZStCxV5dSS++5F
	m8fHEP/tv0Onkf+8FEOnrYnfjtbaY72UB2kDuqU6jAZmuaZALQEnrRMYuoKb2gsVaPrHn3LboRr
	vP90gs2+T+vug7K+Z5e5qZ4jJu+dr8ZfatQb/1toamQGoR+dT0YdZp0xcsiAvsefjNc=
X-Received: by 2002:a05:7301:7c0b:b0:387:51d9:4b39 with SMTP id 5a478bee46e88-38a543b5e8fmr2911540eec.3.1797405153305;
        Tue, 15 Dec 2026 23:12:33 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f0:1d0f::2e5:65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm11476785eec.9.2026.12.15.23.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:12:33 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Wed, 16 Dec 2026 15:12:26 +0800
Subject: [PATCH] clk: sophgo: cv1800: fix gate bit for clk_sdma_aud2 and
 clk_sdma_aud3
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
Message-Id: <20261216-sophgo-clk-sdma-aud-gates-v1-1-a369e481aed5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtoO1HoVcSPaGMNblaabQzEu
 w98B3gnmlQVwwgnVvmqadkxgm8A55X3LKQJI2BwofPBd2TlWHOh+bmRpRcTfxJlfouRTLy4kFw
 /PVpsAI8qi/7uexiv6w8U+ZtzawAAAA==
X-Change-ID: 20261216-sophgo-clk-sdma-aud-gates-ebaf02d07b34
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: linux-clk@vger.kernel.org, sophgo@lists.linux.dev, 
 stable@vger.kernel.org, Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3

In REG_CLK_EN_1, the clock gate bits for clk_sdma_aud0..3 are bits 2, 3,
4, and 5 respectively. Due to a copy-paste error, clk_sdma_aud2 and
clk_sdma_aud3 both used bit 3 (the gate bit of clk_sdma_aud1), leaving
the audio clocks for I2S2 and I2S3 unclocked while toggling I2S1's gate
instead.

Fix the gate bit indices for clk_sdma_aud2 (bit 4) and clk_sdma_aud3
(bit 5).

Fixes: 80fd61ec4612 ("clk: sophgo: Add clock support for CV1800 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
 drivers/clk/sophgo/clk-cv1800.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sophgo/clk-cv1800.c b/drivers/clk/sophgo/clk-cv1800.c
index c1cf9e042d22..966b3ef6cb5c 100644
--- a/drivers/clk/sophgo/clk-cv1800.c
+++ b/drivers/clk/sophgo/clk-cv1800.c
@@ -484,13 +484,13 @@ static CV1800_BYPASS_MUX(clk_sdma_aud1, clk_aud_parents,
 			 REG_CLK_BYP_0, 12,
 			 0);
 static CV1800_BYPASS_MUX(clk_sdma_aud2, clk_aud_parents,
-			 REG_CLK_EN_1, 3,
+			 REG_CLK_EN_1, 4,
 			 REG_DIV_CLK_SDMA_AUD2, 16, 8, 18, CV1800_DIV_FLAG,
 			 REG_DIV_CLK_SDMA_AUD2, 8, 2,
 			 REG_CLK_BYP_0, 13,
 			 0);
 static CV1800_BYPASS_MUX(clk_sdma_aud3, clk_aud_parents,
-			 REG_CLK_EN_1, 3,
+			 REG_CLK_EN_1, 5,
 			 REG_DIV_CLK_SDMA_AUD3, 16, 8, 18, CV1800_DIV_FLAG,
 			 REG_DIV_CLK_SDMA_AUD3, 8, 2,
 			 REG_CLK_BYP_0, 14,

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sophgo-clk-sdma-aud-gates-ebaf02d07b34

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>

