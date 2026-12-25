Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221021;
	b=Mw5tbmkbIUvPK7UzPD6wfNOkgnk0LAHlIzFVZkuFfxOUyGJM9oxrmvpdw6jBVqxIM2Vq
	 q8TjFYN2u8tYzNwM/fF6+zmvWu7593QkHlD4Ww1CWNJSBab3gyXfihz9HL4SSJ2UNisud
	 +4aNByHB6ksFwdTosKgzeGSu5niooTlxe2GCftB3uYvd5wtleYfvpztpHTcfuUa3lYahR
	 jx5pNZXWjUOhsVObBhpxCPGcoWEMutrtR3D5FgrDpGW6iGr3PJcmn52QT3FAj1d1OcmSo
	 PeAWpjkvqTokFAcRnGHl0RgAbTm0Wft1uAtWfWns/YPJEx2bjUOI6JplnhybGm5WRkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221021;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=Xxy/RM7zgubrO302c3NGWlBU4RLYEVh5tvSraKQ/SjQ=;
	b=VvYKlmUcHX7pz+vjJJsP2d2IYqGHuU7jrdH9dBGwiqpfj2K+l+SV5U0jSAjDwmgNQxWi
	 GXL3ou7CEKyMPOhinmr3RP3o/wkQH+TnrXiYW4Pp5sUWBkEP6d2jkUQ2LdqqN8xKzx9FL
	 wu3Raa8LR6LjBj8AXIhLkckNeCPS7aJ15iEEq5Cc9k/ValmAUvTgjFEiT+7BoEJvtpK9L
	 e3F4gNc3Q4iFXwxL2EFlSF0cr1R1jIeHGHgeyxpM0899dbjcM7JrcNODaT3BAlnzxDob3
	 JwK88Du5t0Ww81Xqg/q3Xbf8AW+oAc9qhsf8dnPd4SHWAmEiP5KuIcbsCJAv1CQ/Wtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dcreRF3f;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B96B606A31F
	for <sophgo@lists.linux.dev>; Fri, 25 Dec 2026 17:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B96B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dcreRF3f
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jwtYH5tpbz8vcQ;
	Fri, 25 Dec 2026 18:50:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798221011;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xxy/RM7zgubrO302c3NGWlBU4RLYEVh5tvSraKQ/SjQ=;
	b=dcreRF3flDnxnpAwFLQYJoH8JIu5ZxAUtHpMf497wad6MuRW9CydeQGU2YK2sEA9RZPLnD
	k6uKAdXN/TsPe/gU6pvKX0UXum7Xf5EzDWIYnV+w3JIi53sK1tfbfIfPYmTp/xqVO+N4C1
	fje0f70UPt6PXvR1KZPS9wIccdzl49cNt21REFLkG/n/jT9j8muPuMPpZ8jlF4eBcmiEoM
	pfGNw4zRZlVhrwFiqIn6g7GDozzkIJiRzI+PgpG2ibWxnPWyvl5iGqBLn/hwAovLBIQUdl
	kbqtVltXZLjH9KWqIO8BKOc2j4RYpMQ2t81y6A/TAYzKv2CToCOtiBLIMR5U6g==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Sat, 26 Dec 2026 01:49:40 +0800
Subject: [PATCH 1/2] riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin
 power-source voltages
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
Message-Id: <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>
References: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
In-Reply-To: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220997; l=2191;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=FcuEtvvjmwwsf1KaQeA/4Ef79Sl244eU3oL0X15ShDo=;
 b=Ap01l3i2WJBXMqaBuQnulDAjzFwaGhgJQZ859OrWctj1Ezc5tSewJNOTxtfbcQQ3jtUis579f
 Q+USa0sGdOlBu8btoD2iOEjS2zZfkX4v/L/yAha8bupN4AoaZTx9HlR
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 5d52430a9e42ae36831
X-MBO-RS-META: a9rkiwwzaairpmt4if1uutop7d945gm7

Fix the power-source values to match the Milk-V Duo S v1.1 schematic,
where VDDIO_EMMC and VDDIO_VIVO are 3.3 V and VDDIO_RTC is 1.8 V.
This avoids a voltage mismatch when probing mmc1.

Fixes: 66153532fb18 ("riscv64: dts: sophgo: add initial Milk-V Duo S board support")
Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
index 78a257839f6f..99169198b859 100644
--- a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
+++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
@@ -40,21 +40,21 @@ emmc-rstn-pins {
 			pinmux = <PINMUX(PIN_EMMC_RSTN, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-clk-pins {
 			pinmux = <PINMUX(PIN_EMMC_CLK, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-cmd-pins {
 			pinmux = <PINMUX(PIN_EMMC_CMD, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-data-pins {
@@ -64,7 +64,7 @@ emmc-data-pins {
 				 <PINMUX(PIN_EMMC_DAT3, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 	};
 
@@ -74,7 +74,7 @@ i2c4-pins {
 				 <PINMUX(PIN_VIVO_D0, 7)>;
 			bias-pull-up;
 			drive-strength-microamp = <4000>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 	};
 
@@ -152,7 +152,7 @@ uart4-data-pins {
 			pinmux = <PINMUX(PIN_UART2_TX, 5)>,
 				 <PINMUX(PIN_UART2_RX, 5)>;
 			drive-strength-microamp = <10800>;
-			power-source = <3300>;
+			power-source = <1800>;
 		};
 
 		uart4-control-pins {
@@ -160,7 +160,7 @@ uart4-control-pins {
 				 <PINMUX(PIN_UART2_RTS, 5)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <3300>;
+			power-source = <1800>;
 		};
 	};
 };

-- 
2.55.0

