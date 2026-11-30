Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083052;
	b=xBOUM3S52GyfYyltJjQh03KfHW61Xtezr0A7B03ga8Pg+/uLRz3M4mJhf5qTc/MPE006
	 IctpjHRF4hFEBljWmSSuXYXv7GqE2WX1Vlgar+jnv78PUEmYHdUlAA2rbkV6jLT2j4may
	 eNJ8gGOvc/5Oee/sRoMfQze9qVMHKWtKbAQlbthyfmdKcRKltEGqfdm/HnQZCgkncwL2l
	 vhsCmPTBEqtmVma9FhdHIQGXhoNdr662tu5yCil4BTVLsDXGls0wu5c4e43nr+kn91afw
	 aeqLO26tGvVXuLiKxX5aZM5THx8KrMuwcbIWRgTqe4PRLr4FvceHwuMk1l29ZIJiODg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083052;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=B9pbUKgzXXrB4tZE0dwyVb0yOMYWacn3dqbSEOQRHcg=;
	b=dVvmb48ZeBwKKJlyqcJ+oSTsUKLWBaXlZ6RdQ0E+vifqNpWTyUmimQmMeUMqQyhl5rfi
	 FjfNkXhQCd2yQo2c3crsDeLwHkkV/reGxU4/F/VdiDAjv+/IwS/4W1E0AqqKLQeiuM9ne
	 CeZq0C1ktawOpqNDnoeMz4KywCSjefYwMyYo7WmzmqR6hXE5+vx74PAA3luTpdensTZju
	 8Cs1UTjM9PGTLCjTOMBJ7lRTii8z6TVcCPBgiykFWF/cTtMx169cYU9ZjCnYBSg0aoe5o
	 BTcowdcs7R4/VO9+dH/F+o29uOhE8dSDvyPrm+fOh+CSGvdwAFJGUnzSTO8M1/SJGKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G5JSzz+u;
	arc=none smtp.remote-ip=91.218.175.97
Received: from mta0.migadu.com (out-97.mta0.migadu.com [91.218.175.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06B9606A320
	for <sophgo@lists.linux.dev>; Mon, 30 Nov 2026 23:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G5JSzz+u
X-Envelope-To: sophgo@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/HWUpONAVqBFlCUDbLFgxTomotIuGQqZyr9cU0pgrX4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796083048; v=1; x=1796687848;
 b=G5JSzz+uGeXq3+mpKg21+vQ5sJqwZYXDgFsSR5E/TOT16HWPusB3x8Xg8Qfj3/AMqiE+0JWM
 XXK1rzHY8vHkcOVV+ufyM2b2UNon6132/OI2H6Hb7Zw6/k21PbkRY5KAYLYWCL1QE5C1tpWd7B4
 tAyY323UcHTbWSgFQdxyLgjk=
X-Envelope-To: sophgo@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0d21273012d4b11c;
	Mon, 30 Nov 2026 23:57:28 +0000
X-Mizu-Trace-ID: 0d21273012d4b11c
X-Migadu-Flow: FLOW_OUT
Message-ID: <8a80695b-cac3-4db0-818a-327c945379e1@linux.dev>
Date: Tue, 1 Dec 2026 07:57:23 +0800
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
Subject: Re: [PATCH 2/3] pwm: sophgo-sg2042: add support for CV1800B
To: Hiago De Franco <hfranco@baylibre.com>
Cc: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org,
 devicetree@vger.kernel.org, sophgo@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
References: <20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com>
 <20261117-milkv-duo-pwm-v1-2-3f1786ea57b7@baylibre.com>
 <a89cc221-c555-4690-be71-a755cfb4d27b@linux.dev>
 <mojdxlx4qtvuus4aovisurzq47xlm23r6qbjgn5dlhgmyxtucj@3niteqgkaq54>
From: Chen Wang <chen.wang@linux.dev>
In-Reply-To: <mojdxlx4qtvuus4aovisurzq47xlm23r6qbjgn5dlhgmyxtucj@3niteqgkaq54>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/30/2026 8:57 PM, Hiago De Franco wrote:
> Hi Chen,
>
> On Mon, Nov 30, 2026 at 01:30:55PM +0800, Chen Wang wrote:
>> On 11/17/2026 8:57 PM, Hiago De Franco wrote:
>>
[......]
>>>    /**
>>>     * struct sg2042_pwm_ddata - private driver data
>>>     * @base:		base address of mapped PWM registers
>>> @@ -155,6 +168,14 @@ static void pwm_sg2044_set_outputen(struct sg2042_pwm_ddata *ddata, struct pwm_d
>>>    	writel(pwmstart, ddata->base + SG2044_PWM_PWMSTART);
>>>    }
>>> +static bool pwm_sg2044_get_outputen(struct sg2042_pwm_ddata *ddata,
>>> +				    struct pwm_device *pwm)
>>> +{
>>> +	u32 pwmstart = readl(ddata->base + SG2044_PWM_PWMSTART);
>>> +
>>> +	return !!(pwmstart & BIT(pwm->hwpwm));
>>> +}
>>> +
>> `pwm_sg2044_get_outputen` is only called in pwm_cv1800b_xxx, why not name it
>> as pwm_cv1800b_get_outputen and put it together wtih pwm_cv1800b_xxx
>> functions?
> In this case I was not entirely sure and got confused with the names. I
> agree with you, but pwm_sg2044_set_outputen already exists and
> pwm_sg2044_get_outputen is just the a get function for
> SG2044_PWM_PWMSTART. So for this specific case I believe keeping it as
> pwm_sg2044_get_outputen would be more accurate, what do you think?

Agreed; please maintain the original naming convention.

[......]

Thanks,

Chen



