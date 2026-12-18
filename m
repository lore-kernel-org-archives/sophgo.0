Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613659;
	b=dMoOboLY5aRawq5gEJyy3Ap0b/2oiPTumi8X41qRcjVaioQaFkgBgJMBRqgxA1MukgfD
	 PEDjfPdUgfk0+68h/HRv/JGEcrlh/YaBXobxuiPevPGPmaG0ZMq4VAWpm/f8mLP+zmHsa
	 3ybB99FBxoYjvKgUnKWye03J2pHhoJmW9YNE9ixGf58oSLW1gy4vdvVngCz3iwlXhlU8P
	 HCWtoyFvbMd06iaJRRwur6VuuWIfvykOWLF3dJbdKc8x+UnT2UiQ/vl72KfiGHQEuhEUF
	 Av9wy41FxcS3XrRDFPpr6i0ZVPWuU5+nbDj/TmEMGrp+DidIn6Ct/JoTJm9b6OPXPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
	b=JaXAzElVYMQr0N6Kjiv+zBrUWcd+Q0Gh1RNHJCOWQ0HZdNGbNx+7ylrDsCn4vxCNkso4
	 VpKb9T0dwRqHp18CLZGx0dugmdLM5yNo55cKQ2464MFJzdPgUWwkJyLwEP9Pdj0ya7rxI
	 86LN0CuijaRcuWMFnGc5ccIh1uY8FUg14MAPqYsKZ9rI/crpM7tk/87AOeMpzn3W3DuVH
	 lXEBioi47t5ZWiovTCSgTHPUmlWZEUMwd4JEC+NysXFRsi0Itjj0DPJft9MsbTECXGBS2
	 xraXxnJVfGKwqPREs/yqb402MYcNUkysk6TFqQEvVMnTRUX6xRZHVJGPDR4BUDm6NDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=POXDHT7Q;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D64A606A32F
	for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 17:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D64A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=POXDHT7Q
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56c8410f28so146549566b.0
        for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 09:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613657; x=1798218457; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=POXDHT7QW4bb5/l8Om/s3S6OxlsFxAs25BddzGgX8cbHxCaEZ4HT6PtC3n/hKQrLqb
         SkiZRAUHdAtPRMrFF/tMWZ1lB7MDzUpDOzfHiz6di/4+CDNMK6VH/ZkNyIIOZQ594LRD
         eMXuy/1X5xkvEvgiFGehDTziT94niwJQ9VVDS+jOqrZJEz1sf7i7Qp6XO4oO7PWqCMHU
         c/xbN31jdpUjwQkz89hiUxPga++mtAPczy9DdGW3F5DMQrkQ5mC+vFbxcjgRHI9KHOuS
         vwClR3zM1VOyYQRMFCyXtNBp6XOvPXC7VMjlE/s0uxbjFIohNJtxHDiiIVd4NTODbCNC
         1Ljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613657; x=1798218457;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=eFXL8ZkCELx0Aw/lcl/JQ16DXQ3Cc6UEw//h6YsSYRvkPiaHinBULqks8EjYjfab0g
         SsbnBRbDsOZFRvMRdGqtepwa5IciIbWSv7TYG8mcN0jnOtfVlaVtOhYpdDPyVei/8clo
         E1zABHFMrzSvgT4I3Sezy921QU+aYpbdNhpyqJXzxF8Td7hlFAj5Ic0VtKJD1sR8BgpB
         uz9ELV355FL7CSLIT0nUPOWb29r6C7bjEDXCH8PhSFCElKqggYFbNJz4xGZk1hUWsTf2
         QQusQkw8LkFyaBuni9DEsN4RMwA7NKdqvp8tPLz7XT5wCWKGIONii298Yn0Ti+F5OuZ1
         8YLw==
X-Forwarded-Encrypted: i=1; AL+hErEMBp60wRKRxpJGQwY2pQanLHiGXkRFknvpp7TvPCh/YU/M3DvT9ILT+lHLW5jl5yJcsL0R4gI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFQylnfgi4GPBvjWJqw+Gj4zOTL3pEgSqR0gOXCk5C3pN+AYTv7
	1+H9S9L9/C8mt5rgyJ02VVnRb0OhCbuaxjrmbgigTOWrrfj+4XOd0ANwG5AbywuW8go=
X-Gm-Gg: AZFdTZcIYzB9KjrupsR8T00eZkhB9EF+y/1HVR5FAJ64n6axMTIp5VUMti8M5uAhO6T
	3Hpnt00oYCeYEQPsleoqm4Ci7Imj/SmwaL6wgUjXX2RDkeswmfeNOyAAX208lQ+EcYiYJdC9lCf
	omIcOVnQaZY7yaEo6mJZX466308E/0NN4vlLv7+9kPRYoOk2lvsDMaZqKTij/9c30It42z8luN1
	RsTRBOXlPqVEZTBFLoGMmQg1AZ5goShlbajuc7IZ1pgRWynocI/5SC2UDGY9ZNLeRyZwLV2E089
	RQcMQrNsO1A07Gd0D2JXGhfPdZaNlbwsKr5CLN+U1c8MdFJjieRhp0MUqeh7IYHZzg1SLy3cuIq
	OY1SIpHUbkJUIUH23Hz5ycEE5yW9JgTK/SgZ6f2UDW/zCisV2JgtO+3JNsZecPvxACC2825B5P5
	X3QM1U4CAiXHxcYjWShq/fyUubHSNM0SZOE/ZxpFrGCDxpk1xF2vkIXTeXYl2yeFbfK31b+uzbu
	kXmu0APMqQhCfJu4L/7P7/FS4cY0ToaM3vSAQTaV++N7YdjXdInHvVfT7beu2zLbsdP9ZbF9BCD
	yX42OChzf1lJpkkq5JSSRSn/qJ5ox2qbGLEzewdaVr1TUEejhcX4E1t4Kw1jvxZBTDobz8USLue
	wr3e0/ujbznVtoEQT15FgoOYDL/BZX3anW6kTqg==
X-Received: by 2002:a17:907:b411:b0:c57:4fd0:69d4 with SMTP id a640c23a62f3a-c5991481757mr37633366b.18.1797613656661;
        Fri, 18 Dec 2026 09:07:36 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm22683388f8f.4.2026.12.18.09.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:35 -0800 (PST)
Date: Fri, 18 Dec 2026 18:07:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Chao Wei <chao.wei@sophgo.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Richard Cochran <richardcochran@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
	Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
Message-ID: <ayVnvmKMc9WG-sTw@monoceros>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cfu7qlys4bwye75e"
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>


--cfu7qlys4bwye75e
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
MIME-Version: 1.0

Hello,

On Wed, Dec 16, 2026 at 08:45:36PM +0800, Han Gao wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> provides of_device_id.
<linux/mod_devicetable.h> provides many more *_device_id that you don't
need in this driver and thus introduces unneeded and unwanted build
dependencies. Please drop <linux/mod_devicetable.h>.

> [...]
> +static struct platform_driver sg2042_timer_driver = {
> +	.probe = sg2042_timer_probe,
> +	.driver = {
> +		.name = "sg2042-timer",
> +		.of_match_table = sg2042_timer_of_match,
> +		.suppress_bind_attrs = true,

Is it usual for timer drivers to have .suppress_bind_attrs = true? If
not, a comment why this is needed would be awesome.

> +	},
> +};
> +builtin_platform_driver(sg2042_timer_driver);

Best regards
Uwe

--cfu7qlys4bwye75e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaFEACgkQj4D7WH0S
/k7XGgf/dNfLN8YnRSmzFlm3nooyNkIa8qrieG4SmX+jpjl0Ho/Wkmc/eo9sF9BL
rM2bsdmUgU33fT0B976RLXq5nolDf3TNuUKQ5mnuzrN/KrUWe2rR6bG7K8yATFzq
nYfwmUCqpgnbrIrTFwbby8EaeNH2EcgWF4z1OZ4aYLCGkfds5UayVCLSdqvVV+Vs
81l8+Ub6iqVpcAiNQYzrWp/2HBdVaxIEcyxPEv1Q7Jl9oWFAE+OCL05rTWn7j+fF
dFY7QIvXGMJAjJCh9qO+fPftE3rs99xlTJkdLyfvlmdtuBtjX6r8aFPjLk/xsi4n
aZgXueXN0oN6r5X7qx7ijiPk5/iEtg==
=bQit
-----END PGP SIGNATURE-----

--cfu7qlys4bwye75e--
