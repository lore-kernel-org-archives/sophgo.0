Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136173;
	b=ZlYdaC/HGxai60XS4I01RfhucbAHjqJUiLQD0Ot9os26jcoDrAS21Jxx4yatKhbsqrzC
	 W1G/LP83McfvSvHaJwCLW/KoAkkwqmXdVmaICIPYM/OzFBXDhwdfEg/UASvw+xUoqB1w5
	 z20Vc/fwIvBDHx2Wanxlr4SeDHoLX74Y2VY11Bxbi7kz4XZFYW0CPkhOAOnOheRP5hSWh
	 XRXjBHCnmwUsGVhK8qnh+UKABS+G2sEP4ojXXY0wlyji2yAgSW6SrkwBdtC1w3qoRSbLb
	 QC+vYFqVq6f2g5nxNzSJzoM9kMNqdu05W1xIIzA9Kr5O1RbHgimHedHGlnt3qDoEZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
	b=JHIBtRNvWHyIVZ6tPuh50KNZ+h+t6XQP+kp8gxAaJ3570/HpjZcjJNaPGXijBiLQa6rA
	 UXCrQ1wwPin6J8FuuTS7M4MmXdcdghmOWYx41CR0aNaJjeUoM3G8miYUxcIhWKOtr5saQ
	 vZCAS5FxSvwsq3zpcWasaXmIBbNyONR7vV34kn+NYB7XQBO/wFqPvzBoMTZXItIMiBoYZ
	 95HLMCkGBnQASw8x9h3at5/rVYmTDVbFm1Z7Znv8QdBlRoOM6D2ce7mRv3QAdPOYBUxla
	 6keGJsc71yCF+6qTwE6lGO5cFb9qP2rUhuNe5WJxndzsM1fBpGi8WS6cNVriYG9m3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m0pAjTGW;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C40606A320
	for <sophgo@lists.linux.dev>; Tue,  1 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m0pAjTGW
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso6493246137.2
        for <sophgo@lists.linux.dev>; Tue, 01 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136172; x=1796740972; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=m0pAjTGW4DhHbbKUn4sCm5IEgrdPl3H7UmIYOjTQSWVzSdr9w+64S01OXJGbKTeDIb
         C5kGEVIKYQlGu9Po20ijXfYonsiGUKdrIzMlBfLL9Cp9nQ8zoNnZ7w6JYQbC9kjaNMhr
         AhPwNgF//5oNLKPWikl4wZ5H05Z30MUWrPT3CNfHUjmdxsH8opy5XhnnYdc2nKfR3wSP
         Eh3HpuEbMDxmgDCasSkQzJX/bsteTJPwPh6Vz5GHuNT/xzVUds01/dWk5ahaedCUBKam
         engfU6OsniJay34dxX5yO4F7qaIBePMg2YZQTIzrmusuWAOTijQH3AUFkQjGLXz3GPB9
         tY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136172; x=1796740972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=tWo0XvVAQ8wEdLwetEA5CDXofnBtJAQ492sFWaboSo5yW2oyobQnWwZ4X8HiEi1jt/
         yFRQDV1iBs82P0NShfEvcXUwEBqoxWzZQIfKzAjeZmEsIRkOxOrOvqx9ifG4RRf4kGWi
         rp1iYLZ303Q1786OaNzIjYOK9uV3bj91u9on8wXOZM9YSuy4+9Go0bD5pxCUrBM6Zf5V
         oEJMsv71oD16Rpqvptuv9qfBpsXFfG6W/CzRXnr85uj9oz/Q4JlBGOIPR7CRyXHaMFOm
         i+t0ZEmh/vrf9gR+slF4Nt+iQm3N6gs0nxufDfW/Px1YE2Dgld8nRfHz8oxiTI/glemI
         SRhA==
X-Forwarded-Encrypted: i=1; AL+hErG/gOQlHkWTH0laStOAzpaOGGHdTwNZM9ivy7Qfc6WUne04TMKRLbW31Gux+Y0zJPBYaGFIodo=@lists.linux.dev
X-Gm-Message-State: APuU4Z9ZeTX3sEm/iDPqZZlBITJNQGFMpBM9RdEDgZZ0Xtqq3UuW7A2Y
	nwC0wgjDGMTAK98ESpxoYtJyrJ6HNt9sL4oGWe0AfsctuFwXti84pj69/fK35Q1cD7Q=
X-Gm-Gg: AZFdTZeS1kAR4Qf1RxedORz0kwdIdUuh7gsr6o6ugbiu5VsJWzZA0gdLnzJTMtHcAWJ
	/Wt4F8zj1bWzELxaTgcaxkWACLsd0TzSwH1TPTHvn9LnBGI/psAtbyge0YafQ0fMt8n7BdAgCTO
	COyYj8MfiBh64/eRx+nmBvH1BUr1OhMdfiV4R+Wq2RoGqPXlOf4asDcAXqAedihwcL2avyv6TvV
	Mn8PI7fXroigD5dV9A5nM3Iw/k4qlKAk4GFfi0JV7deFyApjoezMOYiBy8t6UQaEgl3dnAYv2a8
	SvFmTrASotOPZErL4gJs4+KLvS9miy2r7hp1vZtJqC/J3mWiGIGNqY0d5XB6/pHMI4oepnRYzA2
	uIpC3+1L6Wokl5u+RQtJxVzREsXSLnDrrMg1PfpmmdJciOIQQXJXHW4uTKqoJGQOd9CZGUvVmhA
	D8aqCMUOmBrqmesIiIePpfgsMJ7Prsa7aBMc6Q4VonihtmS+a9s5sjoTFazUJVTG6U6kddGdInE
	8N0OBPjYiYcrBQq8SMYBVsYkJm7Hex+yJLhBF5ZGXhNY40dsGl1KRox8SeI8TiGN3LlvFkQBNTY
	EMSJIJYTTLy+sndXLlRnuZqcjb/WcZe7y3FU96JXaoZHteqVh5wB/i69ZRQC/RxifZpT+01Jz5R
	NvTOWUq8miQ==
X-Received: by 2002:a05:6102:54aa:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7d72b340e02mr25484974137.2.1796136172084;
        Tue, 01 Dec 2026 06:42:52 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:51 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:42 -0300
Subject: [PATCH v2 3/3] riscv: dts: sophgo: cv180x: add PWM controller
 nodes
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
Message-Id: <20261201-milkv-duo-pwm-v2-3-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.2

The CV180x/CV181x/SG200x SoCs provide four PWM controller instances at
0x03060000, 0x03061000, 0x03062000 and 0x03063000.

Add the corresponding nodes to the shared cv180x.dtsi, so that they are
available to every SoC including it, and keep them disabled by default
since the boards still need to describe how the outputs are wired.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Reviewed-by: Chen Wang <chen.wang@linux.dev>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 40 ++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e4dde0bead6dea1a2e521613942e8..c478e7eb549f1f204b1fba7a85b80bd99fe55285 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -160,6 +160,46 @@ portd: gpio-controller@0 {
 			};
 		};
 
+		pwm0: pwm@3060000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3060000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM0>;
+			status = "disabled";
+		};
+
+		pwm1: pwm@3061000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3061000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM1>;
+			status = "disabled";
+		};
+
+		pwm2: pwm@3062000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3062000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM2>;
+			status = "disabled";
+		};
+
+		pwm3: pwm@3063000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3063000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM3>;
+			status = "disabled";
+		};
+
 		saradc: adc@30f0000 {
 			compatible = "sophgo,cv1800b-saradc";
 			reg = <0x030f0000 0x1000>;

-- 
2.47.3

