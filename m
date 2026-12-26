Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271562;
	b=e3R1haoh4EdRi4fNRDccLcnJt+gYpVaKd2+bcUf3bNFr1C6ekW0AhJJwGs1TEIa+bHIq
	 FnovnXVz+LcF2e9AYd/v8zZX1TYp2bgeQbbwGFgt5FDGRoWc3ZlxV7rc3DmAjSYmgRvfP
	 r3FZ5bjGo/ramfGBTOG1zzBmHCfZZ5D3vJYp9NmG095narTy6hHiM5XBVKuESL6vvLdYt
	 v3+Nr6C3mO3VxnpNtTrORL6sIwTOd27VqepizrADcf47uCrHBO+hSAVNSLNQWfrxVjx69
	 xoxz8/STuqKnOPZQFdrQ8aXoekHo15jhDdNpCHWfF9esBzsDcDU6BUZnbjz3n75aj9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TI0mXcGtSKoXVlxyFqoH0YNvQjpdY9gO5S07RmihjMk=;
	b=XpT9BTkMtsX+kxMVLFxW4wpUdF0o1UZVpIf3fSvMmBMaloRl8ScIlVXOekj2FD5fNiSp
	 5++hDVENXESE1raRhv5FMMZfxsO/BsqpCbPQy5A0mSWuXXTqVSparSrmEDGhgLw/yMGQW
	 KBkefy7nNF8LuBjqD2GZ0pEP+VvUBhl0Me2CYsd9ojmpG+kIP4R7s3ez4E9Vn/kGEyt2H
	 MrI72IuTIZ/EqluIN1ZfIDgh+1DpGSircvFldHpJ60kM3ZS977gqOOCn4GNCA3sCeFnSG
	 6WpGEm6V7z+icubqXAcF9R5Z13UhsL7Wft1aivzoDzJzQW33SkOPZIMcFDfpLwr1o3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqfHBhZY;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55300606A31F
	for <sophgo@lists.linux.dev>; Sat, 26 Dec 2026 07:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55300606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqfHBhZY
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc758830601so2871975a12.2
        for <sophgo@lists.linux.dev>; Fri, 25 Dec 2026 23:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271561; x=1798876361; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TI0mXcGtSKoXVlxyFqoH0YNvQjpdY9gO5S07RmihjMk=;
        b=hqfHBhZYjZNBNs++5mJaVXxX0e9kiUsX8VhD00No+/wjwgaFHVuyomLaiknNEePr7Q
         9HMqsk4YsYo9vqE2eL7ak5AVO7uHGO6kdlVPIUV1bkvcOL8q+hA9t7Mfsnta4K40twxq
         r0j1nKKj0Hd4vDbAprNTdHkkvxJyn/4Mn5/Gw7Zmkex6Svck248pQfjhZ8uYMljyC2pt
         L2QYrf+lBH1UWcLdofT5Cuq0gPrxKW339Pe87NGdIrqWxojJuMFpZNYMI2vJmTm0IL2N
         ywrypiwqqWDftwj/ZpUKssFHc2WY1dUFiZoU/BG5C3oLaBJwvqrSNhhYAvF+PWi+RPck
         nQ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271561; x=1798876361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TI0mXcGtSKoXVlxyFqoH0YNvQjpdY9gO5S07RmihjMk=;
        b=UAj2TJJYrT2mZzciUQ9gPeRAl/34Nk7r/8bpZRVAEXadkEQlCMD3Wu2Hyaybb+znpS
         mfS6uXF11g1bmJlBzMJXGT85sF58E5uyH9PrKZJC19wcf4C2WzjDPl6uxrVnJ2fHpTth
         RgJQDeHVj74DroqGVBp0H894tMzED23MqMgGVyc5r4HHrnNcfpvLsya5jOhOsI4R1ySA
         h9gnPKHj1kL7H85KHE5aBNVU/9n9scZF4IlAYLRLW34WjTpraru9gjadwQRnUk3Jyu/v
         /Zo0r2Q15ayfjD5IpPCHx38DxzAwdaTZZAESAp2MOgio79cMfXRwqxYhn3ZmxKLmiN3i
         Auig==
X-Forwarded-Encrypted: i=1; AL+hErGWc/yaDG63JlB8AI+7z3pJ7wS0iikUpKclZjbY0E58iHPjaGiDYFydQ5ZCL/7UOZB1bSjth5U=@lists.linux.dev
X-Gm-Message-State: AB4q+uENNLoi70IXTPtHN7YUnvntKyct52NQ0FQ6MAIJCD/FIWWxTSlt
	hymbSGZqCRK5X9RP/ZeYwpdM7ovKTyoBC66H+9pCuQlzGCwgA7dbSJ4X
X-Gm-Gg: AZFdTZcdBNJLTvswav6aO8gO65qZ7fvoXbh/sjQg7cPvwDgygsWjtCfnwK2FFt3pw/z
	aenIUlVEajJikpZo7bds6bl9FK0IZrscTAs1xVjrpg96NNnPFcilIluBKTGpLbHKKwxyr7YZADN
	7t1QRR1SZerht/XL1i9wyIjH1DEDVXNb7YbKDIrkPK3MepR1z7HmPuR1lCzolnB5RAxmPW7Byre
	QpiIAGCzqk0si0Obu8IlIkM1fqAxJuZ3xOFe0Sc3x3flZ0QHpw5QBAPYNm4AprMnqd2OzpNWWUU
	N2pne3ScM+gNhKdEtFke3yhO/TibKK5S1GzYE5CMa48JPSaMz2Yehb4OCWzThjaevE/T+27+T5Q
	khIZ9mn6Vk4scpjDjiKNMihiJJmqhCBRaPDu2b84Jp+jHrTaxw6K9sDUBspz6S+wDiLw3R9E464
	VCG6lmaox8094oJ0pFiNm2jSBPj6RgRYPD5biNskGpdam/dUFqCRPBt4XmdE3B6bWeb3XH1r/Wh
	MGKs8aX3MV8rfTjLcsXhcdlCgk/Mz6ntQMNUshJF9QLxLzcw8h5LxGF3bQOokTHTn7ABb+uxy//
	Lr1tOyC1lFj5pUMYk6RENR9St34BbJpGue2lotyNl/vkkf6ypg==
X-Received: by 2002:a17:90b:3c49:b0:3bb:f5c6:24e1 with SMTP id 98e67ed59e1d1-3bbf5c6251fmr7504317a91.8.1798271561542;
        Fri, 25 Dec 2026 23:52:41 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm25498495ad.9.2026.12.25.23.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:52:41 -0800 (PST)
Date: Sat, 26 Dec 2026 15:52:09 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	sophgo@lists.linux.dev
Subject: Re: [PATCH 1/2] riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin
 power-source voltages
Message-ID: <ay9xeauoTp0BEVG1@inochi.infowork>
References: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
 <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>

On Sat, Dec 26, 2026 at 01:49:40AM +0800, Shuwei Wu wrote:
> Fix the power-source values to match the Milk-V Duo S v1.1 schematic,
> where VDDIO_EMMC and VDDIO_VIVO are 3.3 V and VDDIO_RTC is 1.8 V.
> This avoids a voltage mismatch when probing mmc1.
> 
> Fixes: 66153532fb18 ("riscv64: dts: sophgo: add initial Milk-V Duo S board support")
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> index 78a257839f6f..99169198b859 100644
> --- a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> +++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> @@ -40,21 +40,21 @@ emmc-rstn-pins {
>  			pinmux = <PINMUX(PIN_EMMC_RSTN, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-clk-pins {
>  			pinmux = <PINMUX(PIN_EMMC_CLK, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-cmd-pins {
>  			pinmux = <PINMUX(PIN_EMMC_CMD, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-data-pins {
> @@ -64,7 +64,7 @@ emmc-data-pins {
>  				 <PINMUX(PIN_EMMC_DAT3, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  	};
>  
> @@ -74,7 +74,7 @@ i2c4-pins {
>  				 <PINMUX(PIN_VIVO_D0, 7)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <4000>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  	};
>  
> @@ -152,7 +152,7 @@ uart4-data-pins {
>  			pinmux = <PINMUX(PIN_UART2_TX, 5)>,
>  				 <PINMUX(PIN_UART2_RX, 5)>;
>  			drive-strength-microamp = <10800>;
> -			power-source = <3300>;
> +			power-source = <1800>;
>  		};
>  
>  		uart4-control-pins {
> @@ -160,7 +160,7 @@ uart4-control-pins {
>  				 <PINMUX(PIN_UART2_RTS, 5)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <3300>;
> +			power-source = <1800>;
>  		};
>  	};
>  };
> 
> -- 
> 2.55.0
> 

I think you need an extra check, IIRC 3.3V and 1.8V pin have different
drive strength. This means changing the power-souce may not be enough,
as the same strength value may lead to different hardware strength.
Please do a double check. Thanks.

Regards,
Inochi
