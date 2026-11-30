Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016872;
	b=w/mEHNHBdLqfGYR/IpzHMhLQRr+itUfh6boiGpKKA3IAVfVNmTAjdu2UqSi9+lLoulfZ
	 vn1ggrqWZKVVCfdo9tTi/KYK5Eg3jBZD6QVmeZcjXORj7Ql5/lRnifYqgk6MWMq1w59y2
	 LjZqqv/jgIK5aaKoDa98fhOxJGCpDoa/1sAHLIExZqoaZtuXk6c9XnsOgs2XpuKUqr3+4
	 j1E9JpYVIN8eN0PVk5vkWydtBJrTo1yjj7ARZUBFr54SiC9P9bDsdic//8kxUVl2SvEIP
	 aob1fL1I1pgWCYmiqLDTPV/5p/Qa/tQ4ouExdEItcgeyPPDv2i2Pmleeylx+Isu8J0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016872;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=U/21uUWRz9OgUFRAorl3vlCpNVoVaIAgkZ2Lyz4AnAk=;
	b=OI26v8G13hNIHx3xyC1bqtm4blGhRlwk6p7r2U19EUdpC1l4Hw4btTw1RAKXOfCqhNBX
	 AuztBuAljo7cGsEzNGBQvdFHFdrPPgXx4xTXTyNnLzq9+k3AC1DNW2zVua2S04NgbIaBS
	 TxbTjb4Cil1wnF7s2kkyocgFknCLKQgcuz/Y/dNfgq1ItccINuc1h/yTI4xAgR8n0HBLs
	 4U29IeSK/1FxDKQG5TY74ymcU7MmVhR2VHZGjrVwQxK7z4dEL4pIaLPdzsERPRkKgbi/I
	 pwfYSaaF570rLg54j8bI8DKVGE2G1vNaPsPryLVLWyoJEgacZC1Oa+qzcKodYd2qxiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TpkKJ8l6;
	arc=none smtp.remote-ip=91.218.175.185
Received: from mta0.migadu.com (out-185.mta0.migadu.com [91.218.175.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33237606A329
	for <sophgo@lists.linux.dev>; Mon, 30 Nov 2026 05:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33237606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TpkKJ8l6
X-Envelope-To: sophgo@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=2mNmmW7oRbGkw0yU1tyRuvBhEzL9OK41WrYc7cVw/YU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796016869; v=1; x=1796621669;
 b=TpkKJ8l608rbyY4cnLKI3yhd08/yw6bRdZi9y7h5MCY+iqZhavTkdAKjMZ4Mt0HWxSdwwLSo
 QXn5zKK5LAlwBDX8GKwMRPtKEsAE1qVqirhFoNcSHP/Zji7Z0hWSy9zIKPhjOtd5wlvQoeGbW+D
 YXq/CC3Q6MY61h6hH+mAZ+ls=
X-Envelope-To: sophgo@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f6d71fb33cae87ca;
	Mon, 30 Nov 2026 05:34:29 +0000
X-Mizu-Trace-ID: f6d71fb33cae87ca
X-Migadu-Flow: FLOW_OUT
Message-ID: <dbcbde27-02ed-423c-97c1-d33062fa9ad2@linux.dev>
Date: Mon, 30 Nov 2026 13:34:26 +0800
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] riscv: dts: sophgo: cv180x: add PWM controller nodes
To: Hiago De Franco <hfranco@baylibre.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org,
 devicetree@vger.kernel.org, sophgo@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
References: <20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com>
 <20261117-milkv-duo-pwm-v1-3-3f1786ea57b7@baylibre.com>
From: Chen Wang <chen.wang@linux.dev>
In-Reply-To: <20261117-milkv-duo-pwm-v1-3-3f1786ea57b7@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/17/2026 8:57 PM, Hiago De Franco wrote:
> The CV180x/CV181x/SG200x SoCs provide four PWM controller instances at
> 0x03060000, 0x03061000, 0x03062000 and 0x03063000.
>
> Add the corresponding nodes to the shared cv180x.dtsi, so that they are
> available to every SoC including it, and keep them disabled by default
> since the boards still need to describe how the outputs are wired.
>
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>

Reviewed-by: Chen Wang <chen.wang@linux.dev>

Thanks,

Chen

> ---
>   arch/riscv/boot/dts/sophgo/cv180x.dtsi | 40 ++++++++++++++++++++++++++++++++++
>   1 file changed, 40 insertions(+)
>
> diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
> index d2ec70fd515e..c478e7eb549f 100644
> --- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
> +++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
> @@ -160,6 +160,46 @@ portd: gpio-controller@0 {
>   			};
>   		};
>   
> +		pwm0: pwm@3060000 {
> +			compatible = "sophgo,cv1800b-pwm";
> +			reg = <0x3060000 0x1000>;
> +			#pwm-cells = <3>;
> +			clocks = <&clk CLK_PWM>;
> +			clock-names = "apb";
> +			resets = <&rst RST_PWM0>;
> +			status = "disabled";
> +		};
> +
> +		pwm1: pwm@3061000 {
> +			compatible = "sophgo,cv1800b-pwm";
> +			reg = <0x3061000 0x1000>;
> +			#pwm-cells = <3>;
> +			clocks = <&clk CLK_PWM>;
> +			clock-names = "apb";
> +			resets = <&rst RST_PWM1>;
> +			status = "disabled";
> +		};
> +
> +		pwm2: pwm@3062000 {
> +			compatible = "sophgo,cv1800b-pwm";
> +			reg = <0x3062000 0x1000>;
> +			#pwm-cells = <3>;
> +			clocks = <&clk CLK_PWM>;
> +			clock-names = "apb";
> +			resets = <&rst RST_PWM2>;
> +			status = "disabled";
> +		};
> +
> +		pwm3: pwm@3063000 {
> +			compatible = "sophgo,cv1800b-pwm";
> +			reg = <0x3063000 0x1000>;
> +			#pwm-cells = <3>;
> +			clocks = <&clk CLK_PWM>;
> +			clock-names = "apb";
> +			resets = <&rst RST_PWM3>;
> +			status = "disabled";
> +		};
> +
>   		saradc: adc@30f0000 {
>   			compatible = "sophgo,cv1800b-saradc";
>   			reg = <0x030f0000 0x1000>;
>
