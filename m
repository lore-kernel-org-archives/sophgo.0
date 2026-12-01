Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136163;
	b=1FcEVL2hY6M9H84/2NeHbznHhZkWOyCgj+beddCDTJAImpqDilTgJeiU1wj7YHfDv6sU
	 jWlEyd5SLloCyR0GjmRBzF0KrMaoCF665ROr+ZiHdIhOSlobdyFqwwiBMQxANrB2SWls4
	 Bkz7Ebky83YL5IyxnNmy3D8j5oN0dTPTxAg779zJkdsXRxN7YsSyyFSxocnsQvHPz1Wre
	 b5+WT0P9ktalUUuEbVjs/st/ZvBo216JY0wLphROVnbPDFxBdyfHDufRRIuJltJlykUca
	 eLnh4kTVqAKhA4WGRfvbNjAt52w82DMTWek9YGDRlpWIhWb8t1ctf2DXwArKWulJpIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
	b=L/lUbS3LKZvKu367Vm3EPiy1NXyFl610sr21HbdhCHxIQRq5v4LTjoxa0vDqjifVzdAu
	 kTgzRATeSFZB5DGKuLcI5e0p9oe+rRSKHoNxwNZYS2XJdi8+yZTsEmlkrkzG5Jhrgq21j
	 Pgmxj5laakLiidvFKrYJzAIQy+xOxGy2WyTJ6oKxb9dembKAK7trxr0D5W6T0wP0w8fn2
	 plxgFhXtJyhnYLO3NkikMFqX98XIMZahNadIcZS/8ESLcGIiuS6cDhJ1uQNdd98siaDeQ
	 xy1UafHZvtJHquQDbw2Y64zeS3m6JASNhRo0E7A4XwZT6lbuwLWtm11ptKwVvEz6DsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FvNQwENr;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9DB606A331
	for <sophgo@lists.linux.dev>; Tue,  1 Dec 2026 14:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9DB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FvNQwENr
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-745497ac8fcso4296548137.0
        for <sophgo@lists.linux.dev>; Tue, 01 Dec 2026 06:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136162; x=1796740962; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=FvNQwENrR+ws07bwukHso+5sZhdn5ZwgqPDyA1HsGye0mJnDW+7S5CdG7Gjx9STugr
         6kJwdRX4Ni9XEDsWcvmqzWhYUzZOVR/LjRbyIxK9v2+XAQMJFAlH8g59zzEsKjMk2VL/
         KzNtXLvap/ds4pnP9NnXvHlziQ6OZhVWbtS7KwkdCW5XVWm31Y0J/USYDOsbnZqaq7rk
         SvKDQT4TJw5lE/h5+ettl+Qdqneb3eKteGJheRHbXFqlswuBAgOvcD/CMrViLFZPcg2S
         BVsk6gZ2RlDSmYJLd1lqsw8DZPKLDZrEbaaAFufNNAtSZddfvQz8NqAjjTcPszRtbzJR
         L6XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136162; x=1796740962;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=aJQwmsmjRi8jUSo8QC4zbUlQ54GsYwnpM2Bnappf5DbtsnXi3H29pAbo/x+xlI9DFC
         QMmWn8W8QCva8C9WWLOG/eToRcn2MvNVOsGctVAGEDhG4nxl06kdme8N9jyfUWS3yZzb
         eZgXimiDpAePjzPABbRBFeEC76AmngR3YKQPMhywYC+AM78AbfPo5AlykXhWeGSlaxwh
         EllsaLnju36koG0YWsrfEccFpMFvg+X/fo1c7dSxnXBBtO8pJ2DgDKe8HUWcJnXhfRse
         m3FOtp/v7FS1BZQaFC0UiOGxD5qZBwjd3nWus6mGpbfCUNyLrzoBqpQMcqrVUVxaDubs
         p7Pw==
X-Forwarded-Encrypted: i=1; AL+hErG1ofdiSVlEmSSdg17xt/QcMOVAvTmJbqjnso7S6CSjpjprljnmbs1rC7VszFUoYjKkNDLnsI8=@lists.linux.dev
X-Gm-Message-State: APuU4Z9RLyf9UmcsTIbA4ssg/qwnQ9LNjLRo4bBQqUl/Oxo1mhxOXBPf
	kvIC3vkDnblfsGJMOFiCquVADEgHrumIGfSYR1B6eo7F8bPkNo2VcmeLBdf60KOfjZ8=
X-Gm-Gg: AZFdTZc+k3+gXZmqfch1M7nQ+H6M5rwHCP+g83Uc/BlAAPIGYNeCcFD+To6HsA/sWbG
	++8D+D8Cx9foGDxP3WGRG1BMkjdVqBxvyaz4f2KCn+QnU49xNkvRZ2fTpnLK+gTKbgKQXtQRtKx
	3VjBM1nSp2kxPynMd5qCnpkSUEQFU2YnQx3DpsVfzfNno5D+iu+iUayneexmELAV5FOdziFBlwx
	DRhP7nEdQK/Ix0FYLW/SVRfIYoaZ+d7RS6wZQqEng9ePLSxUk1Vv1tq5f2luMpOhuFqQUHyzlmX
	8f+rpuhwHsqTunUAIwkA9B4dYjDIGz15RkGNG8b5JDXCw239giB2j8O8jfxo6H+QjlP+Q7/c014
	kRJAfGt7ACOVMtmh6//mok1sG1A/GkaGCTpAEzu3WGg0mypraZbldCQiF3rWxHE7wkRWHxaRa7K
	AXZELmIHo9Etn+BKhZZ9J1p8lZRl7uSSgNch0y83opnQvzsCMcxpvtR0vi+NL57LyDyHLwCgmA0
	+DOi5raWtPxs5TdU2SDiKw6u2uRH9q5ESjb82cHwj7bbAadHpzyxRA/6z9mNxpMSbQBCV2blsLV
	ijqGbamMMXLvXGqEKzuXFdXwRPdOVhm5CT9QJymx1zDPKU1eg0Cuz99PU0WlwNQ5HX9I4Pnb49u
	FMzk3a19tSA==
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr22848097137.4.1796136161898;
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:40 -0300
Subject: [PATCH v2 1/3] dt-bindings: pwm: sophgo: add PWM controller for
 CV1800B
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
Message-Id: <20261201-milkv-duo-pwm-v2-1-8878b93f0db9@baylibre.com>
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
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2

The Sophgo CV1800B SoC has four PWM controller instances that are
derived from the controllers found on the SG2042 and SG2044 SoCs.

Add the "sophgo,cv1800b-pwm" compatible string and update the binding
title to cover all supported SoCs.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
index e0e91aa237ec5b7e917b86d132a2c1a356d0616b..11544b47c1b373f55d984c0b0452a22c1aa26be5 100644
--- a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/pwm/sophgo,sg2042-pwm.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Sophgo SG2042 PWM controller
+title: Sophgo SG2042/SG2044/CV1800B PWM controller
 
 maintainers:
   - Chen Wang <unicorn_wang@outlook.com>
@@ -18,6 +18,7 @@ allOf:
 properties:
   compatible:
     enum:
+      - sophgo,cv1800b-pwm
       - sophgo,sg2042-pwm
       - sophgo,sg2044-pwm
 

-- 
2.47.3

