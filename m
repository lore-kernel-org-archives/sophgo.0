Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043444;
	b=AoEL2GQNdehSyNSQ9Hp/euxodYJ0W3hfV04ndrLy7t7KRj3950ZJFOqND5UNP9pm16Xr
	 3u3QDv8LrMDoc1VOk8SPvNbYADHN/kt/WSov29kpyH8hamymPtWDdcfuT/kUa8lNmWErU
	 92m7Pz/OLJfpA0I7Ik63wkF4/rkRTp+XAXpsl1d2lzra1e0jwQ9CuTw6KooHKZ6mtb6Sb
	 YZBFnq6C+B6Lmn4Gn1RPJ8UCAuXH4oIeX0gzkJH/pelQo2WmMXgJ8SnFO8LTohJGNA7Yc
	 Tr5KetKQy8WwFXFP9AP0x9frsnOZrUxx6NYROWG1J5v6cScmLXdlnPMOSebnTYdrCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LCgKkewxZ16pulHdDsMUCO9XDjX4nlygh40Gibgm2ec=;
	b=fLxTvrNSaHjiTGZ28iW2NjxV1g+kAhB+/oWN2x/B1NoSy5bL8WI5Pw65mV1uBFizjHte
	 NyWO/DzanW+9P+3hCHZQlT3wbHPXUNRhuz/8o/jKrOCyV+fyDORs5O+Q762eSOZ2O+Tpt
	 GvU/PkTQmg/5UtQl4t4Ylxj5WxSvgCBv6Q7HNHbDiA8YCDEaDPJv2NzHrzrPAWDmeLxNj
	 OUHGYO6JKLWWdgQ4FPO4+5BnRPvDHySwOUb3B1jc0PLMshnaSFPLF02qNrkcTD4gFhgFi
	 w8GbHgkHRqWTg0v+OAYTRSbo7Tg/NBUWp4eTgJ8ivA6B4iLinseI792gM0BvZrOPUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ode3257e;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9306A606A32E
	for <sophgo@lists.linux.dev>; Mon, 30 Nov 2026 12:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9306A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ode3257e
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5ee27c9eec0so3309367e0c.2
        for <sophgo@lists.linux.dev>; Mon, 30 Nov 2026 04:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796043442; x=1796648242; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCgKkewxZ16pulHdDsMUCO9XDjX4nlygh40Gibgm2ec=;
        b=ode3257eLSq/BTDHcVqVuUD6KYF8iMq5to2fhzDS1/ic4TJXGOapBP4XXqesvOPb+S
         PjUzI5ekFadaL3piAgivaoQNEmB/hBJxdQ6ag62+YBJFhO7Ui0EyxqZ040gteML5pV4c
         rCHBgA2eEW2WNs99Zp6yiS3H+cTd0flGPkjJ9uzJnWZOFPS0fJb6kQS66oQ44QwXUpFL
         VJhpiF/2aHUHGCuHOM3YFw9ueANlkbGlE0KX2ZLBFNJBF8xmbnAj5jOoQwfPQax8RUM5
         NjRcwGYHOZLt/RTEyeYWOl7LdWjRB2Jmj2LOFhXCeGslp95+Ma2/P1gvg4dUfuA0sGP1
         5Azw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043442; x=1796648242;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCgKkewxZ16pulHdDsMUCO9XDjX4nlygh40Gibgm2ec=;
        b=TEYGeTCjV2+s1DVPP0o0b9aOBHeNJiIatFPbVp/3eopkpMwFf9CtwDym7XyI+nkxkI
         GHFcQLOmwFQmcyO1NCjLdh+hYa+zo0i3abmt5ZrSpjjgBMhqSd1Dhjq3PcDs+yEXmVzk
         uUg4bADSqjGqOxNqvEGyJXe+Rv75LDk8KK04fsrfQPE6H1D73G7Fdq7FmRHjnzZ7BPeJ
         qhiHAkcaQmxPoi5LLjfrIRm9C6cuLGLR1HVxabIPImQMDf2N0q3WvartaByiYi2x0WvO
         s407qZE3qNJCnpaQQYMgjxkDe+f8QSizlVw0ouV7nmiCiDBw1aA37uPht8uBAaeESTRO
         C2IA==
X-Forwarded-Encrypted: i=1; AL+hErGalZAnvE9mDAFcI5RUoZoIZljlwgwQAPR1S4qpidDNhmI3lHQ8hhrFOFpaQgzVUkXy2ohHmJE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/neCwUmsz2d3PGOKYPvES4RVDhu/zDgPHLXTBI/BaoFezptFMt
	mFfM0AjHFvUJcoOLR7bfElrLFHCMz5xjwsIhA92/i5CcdZ0q28pdGWAVIYndrUfhxDQ=
X-Gm-Gg: AZFdTZcyg1s22Df0OOZXj/R3TAxwl7g4gbTsTgzFMdw9diMjdpGAV/Hmwvo3n53xZIE
	P+5KUO6UqZWzfSQyvRL1qjLx0BgRjJ5BoGTsGFjWXqIxM6nMehnYKLTV+AdF5+AWlJK6LJnZKJm
	Bi9ke9m6wTCrVRktmn8brKfqGuFvfec0EGL6KufTjFfnJrqlziaQlMkYkeqRLqCini8km1WG4pw
	1cA3B1WJ2pRziPY7sczPqn8JH/aHY1xYqv0tJUggmwycoeekIWC7xfqPzmfd8gmcakFVeeXKiDO
	z8BJIm2RasofiosIo63s74QYAz0WZbkGJ7CBpiOFxDrnPlIXE77maC51HqXSEHmGl9W590liSSG
	TgB8Q+IIA45LiY3uGQH7pIUr+kR+VbjWA/dp9H2i7T/w9Z2uo6EhFZ5/1S78bWyjHdv7OmfvAle
	Ns6N+xF23d+t3lo1iel803QzupJQ0WckY7+QVYvm2k1iTpfLAo0Ibu431LanO1gw8p0W+jfGpUa
	EAWSuq+eEBaF4GzYH5DFgiA67ETEjZgVge80C0WMqfJZ7ZqNqppXsog1Kz5fZAJ8xeDHPLW1VpW
	c5Qo52BHovLaJGUFZVv8AjyG2L0BgAaXgj7DYvU2VIijOuJxcnPKSqLsH7qxf7AbJ30d6Qxv0j9
	0cswRvuAE
X-Received: by 2002:a05:6122:3295:b0:5eb:2a6e:d3a7 with SMTP id 71dfb90a1353d-5ee8aeeea34mr19137650e0c.12.1796043442185;
        Mon, 30 Nov 2026 04:57:22 -0800 (PST)
Received: from localhost ([2804:14c:4c5:8bf0:ed2f:8706:26c4:46d9])
        by smtp.gmail.com with UTF8SMTPSA id 71dfb90a1353d-5ee8b653081sm32674713e0c.16.2026.11.30.04.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:57:21 -0800 (PST)
Date: Mon, 30 Nov 2026 09:57:19 -0300
From: Hiago De Franco <hfranco@baylibre.com>
To: Chen Wang <chen.wang@linux.dev>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/3] pwm: sophgo-sg2042: add support for CV1800B
Message-ID: <mojdxlx4qtvuus4aovisurzq47xlm23r6qbjgn5dlhgmyxtucj@3niteqgkaq54>
References: <20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com>
 <20261117-milkv-duo-pwm-v1-2-3f1786ea57b7@baylibre.com>
 <a89cc221-c555-4690-be71-a755cfb4d27b@linux.dev>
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
In-Reply-To: <a89cc221-c555-4690-be71-a755cfb4d27b@linux.dev>

Hi Chen,

On Mon, Nov 30, 2026 at 01:30:55PM +0800, Chen Wang wrote:
> 
> On 11/17/2026 8:57 PM, Hiago De Franco wrote:
> > The CV1800B SoC embeds four instances of a PWM controller derived from
> > the one found on the SG2042 and SG2044 SoCs. The register layout is
> > mostly the same, but there are some differences handled by this patch:
> > 
> > - PERIOD and HLPERIOD are 30 bits wide and PERIOD must be strictly
> >    greater than HLPERIOD. As a consequence, a 100% duty cycle cannot be
> >    represented and the period must be at least two input clock cycles.
> > - The meaning of the POLARITY bit is inverted compared to the SG2044:
> >    0 selects a low default level and 1 a high default level.
> > - A polarity change takes effect immediately, even while the channel is
> >    running.
> > - New values written to HLPERIOD/PERIOD while the channel is running are
> >    only latched after a 0 -> 1 -> 0 sequence on the PWMUPDATE bit.
> > - When the counter is stopped, the pin is parked at the level selected by
> >    POLARITY. Emitting the inactive level would require changing POLARITY,
> >    which would make the polarity read back from the hardware differ from the
> >    requested one, so the driver disables the output instead.
> > 
> > Add a dedicated set of pwm_ops for the CV1800B to take these differences
> > into account, and update the module description accordingly. Update the
> > Kconfig entry to describe all the SoCs supported by the driver,
> > including the already supported SG2044.
> > 
> > This was tested on Milk-V Duo with a logic analyzer (GP4/pwm1 ch1).
> > 
> > Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> > ---
> >   drivers/pwm/Kconfig             |   7 +-
> >   drivers/pwm/pwm-sophgo-sg2042.c | 201 ++++++++++++++++++++++++++++++++++++++--
> >   2 files changed, 199 insertions(+), 9 deletions(-)
> > 
> > diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> > index 729776086879..877d5bfa0bb0 100644
> > --- a/drivers/pwm/Kconfig
> > +++ b/drivers/pwm/Kconfig
> > @@ -671,11 +671,12 @@ config PWM_SL28CPLD
> >   	  will be called pwm-sl28cpld.
> >   config PWM_SOPHGO_SG2042
> > -	tristate "Sophgo SG2042 PWM support"
> > +	tristate "Sophgo SG2042/SG2044/CV1800B PWM support"
> >   	depends on ARCH_SOPHGO || COMPILE_TEST
> >   	help
> > -	  PWM driver for the PWM controller on Sophgo SG2042 SoC. The PWM
> > -	  controller supports outputing 4 channels of PWM waveforms.
> > +	  PWM driver for the PWM controller on Sophgo SG2042, SG2044 and
> > +	  CV1800B SoCs. Each controller supports 4 channels of PWM
> > +	  waveforms.
> >   	  To compile this driver as a module, choose M here: the module
> >   	  will be called pwm_sophgo_sg2042.
> > diff --git a/drivers/pwm/pwm-sophgo-sg2042.c b/drivers/pwm/pwm-sophgo-sg2042.c
> > index 0b6461172e6a..45eb1871a127 100644
> > --- a/drivers/pwm/pwm-sophgo-sg2042.c
> > +++ b/drivers/pwm/pwm-sophgo-sg2042.c
> > @@ -1,21 +1,30 @@
> >   // SPDX-License-Identifier: GPL-2.0
> >   /*
> > - * Sophgo SG2042 PWM Controller Driver
> > + * Sophgo SG2042/SG2044/CV1800B PWM Controller Driver
> >    *
> >    * Copyright (C) 2024 Sophgo Technology Inc.
> >    * Copyright (C) 2024 Chen Wang <unicorn_wang@outlook.com>
> >    *
> >    * Limitations:
> > - * - After reset, the output of the PWM channel is always high.
> > + * - After reset, the output of the SG2042 PWM channel is always high.
> >    *   The value of HLPERIOD/PERIOD is 0.
> >    * - When HLPERIOD or PERIOD is reconfigured, PWM will start to
> >    *   output waveforms with the new configuration after completing
> >    *   the running period.
> > - * - When PERIOD and HLPERIOD is set to 0, the PWM wave output will
> > + * - When PERIOD and HLPERIOD is set to 0, the SG2042 PWM wave output will
> >    *   be stopped and the output is pulled to high.
> > - * - SG2044 supports both polarities, SG2042 only normal polarity.
> > - * See the datasheet [1] for more details.
> > + * - SG2044 and CV1800B support both polarities, SG2042 only normal polarity.
> > + * - On CV1800B the pin is parked at the level selected by POLARITY while the
> > + *   counter is stopped. Emitting the inactive level would require changing
> > + *   POLARITY, so the driver disables the output (input mode) instead.
> > + * - On CV1800B a polarity change takes effect immediately, even while the
> > + *   channel is running.
> > + * - On CV1800B a 100% duty cycle is not representable. It is rounded down to
> > + *   one input clock cycle less than the period.
> > + * - On CV1800B the period must be at least 2 input clock cycles.
> > + * See the datasheets [1] and [2] for more details.
> >    * [1]:https://github.com/sophgo/sophgo-doc/tree/main/SG2042/TRM
> > + * [2]:https://github.com/sophgo/sophgo-doc/tree/main/SG200X/TRM
> >    */
> >   #include <linux/clk.h>
> > @@ -44,10 +53,14 @@
> >   #define SG2044_PWM_POLARITY		0x40
> >   #define SG2044_PWM_PWMSTART		0x44
> > +#define SG2044_PWM_PWMUPDATE		0x4c
> `SG2044_PWM_PWMUPDATE` is only called within `pwm_cv1800b_set_pwmupdate`;
> why is `CV1800B_PWM_PWMUPDATE` not used instead?

Will add this on v2, thanks.

> >   #define SG2044_PWM_OE			0xd0
> >   #define SG2042_PWM_CHANNELNUM	4
> > +#define CV1800B_PWM_MAX_PERIOD	GENMASK(29, 0)
> > +#define CV1800B_PWM_MIN_PERIOD	2
> > +
> >   /**
> >    * struct sg2042_pwm_ddata - private driver data
> >    * @base:		base address of mapped PWM registers
> > @@ -155,6 +168,14 @@ static void pwm_sg2044_set_outputen(struct sg2042_pwm_ddata *ddata, struct pwm_d
> >   	writel(pwmstart, ddata->base + SG2044_PWM_PWMSTART);
> >   }
> > +static bool pwm_sg2044_get_outputen(struct sg2042_pwm_ddata *ddata,
> > +				    struct pwm_device *pwm)
> > +{
> > +	u32 pwmstart = readl(ddata->base + SG2044_PWM_PWMSTART);
> > +
> > +	return !!(pwmstart & BIT(pwm->hwpwm));
> > +}
> > +
> `pwm_sg2044_get_outputen` is only called in pwm_cv1800b_xxx, why not name it
> as pwm_cv1800b_get_outputen and put it together wtih pwm_cv1800b_xxx
> functions?

In this case I was not entirely sure and got confused with the names. I
agree with you, but pwm_sg2044_set_outputen already exists and
pwm_sg2044_get_outputen is just the a get function for
SG2044_PWM_PWMSTART. So for this specific case I believe keeping it as
pwm_sg2044_get_outputen would be more accurate, what do you think?

> >   static void pwm_sg2044_set_outputdir(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> >   				     bool enabled)
> >   {
> > @@ -208,6 +229,171 @@ static int pwm_sg2044_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> >   	return 0;
> >   }
> > +static int pwm_cv1800b_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
> > +				 struct pwm_state *state)
> > +{
> > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > +	unsigned int chan = pwm->hwpwm;
> > +	u32 hlperiod_ticks;
> > +	u32 period_ticks;
> > +	u32 pwm_polarity;
> > +
> > +	/* PWMSTART is set to 1 while the channel is running. */
> > +	state->enabled = pwm_sg2044_get_outputen(ddata, pwm);
> > +
> > +	period_ticks = readl(ddata->base + SG2042_PWM_PERIOD(chan));
> > +	hlperiod_ticks = readl(ddata->base + SG2042_PWM_HLPERIOD(chan));
> > +
> > +	if (!period_ticks) {
> > +		/*
> > +		 * No waveform is configured, so don't report a duty_cycle
> > +		 * larger than the period.
> > +		 */
> > +		state->enabled = false;
> > +		state->period = 0;
> > +		state->duty_cycle = 0;
> > +	} else {
> > +		if (hlperiod_ticks >= period_ticks)
> > +			hlperiod_ticks = period_ticks - 1;
> > +
> > +		state->period = DIV_ROUND_UP_ULL((u64)period_ticks * NSEC_PER_SEC,
> > +						 ddata->clk_rate_hz);
> > +		state->duty_cycle = DIV_ROUND_UP_ULL((u64)hlperiod_ticks * NSEC_PER_SEC,
> > +						     ddata->clk_rate_hz);
> > +	}
> > +
> > +	pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> > +
> > +	/*
> > +	 * Without a configured waveform POLARITY has no meaning, so report the
> > +	 * neutral default instead of the register's reset value.
> > +	 */
> > +	if (period_ticks && !(pwm_polarity & BIT(chan)))
> > +		state->polarity = PWM_POLARITY_INVERSED;
> > +	else
> > +		state->polarity = PWM_POLARITY_NORMAL;
> > +
> > +	return 0;
> > +}
> > +
> > +static void pwm_cv1800b_set_pwmupdate(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> > +				      bool enable)
> > +{
> > +	u32 pwm_update = readl(ddata->base + SG2044_PWM_PWMUPDATE);
> > +
> > +	if (enable)
> > +		pwm_update |= BIT(pwm->hwpwm);
> > +	else
> > +		pwm_update &= ~BIT(pwm->hwpwm);
> > +
> > +	writel(pwm_update, ddata->base + SG2044_PWM_PWMUPDATE);
> > +}
> > +
> > +static void pwm_cv1800b_set_polarity(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> > +				     bool high)
> > +{
> > +	u32 pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> > +
> > +	/*
> > +	 * POLARITY on CV1800B is the opposite of SG2044: 0 selects a low
> > +	 * default level (HLPERIOD counts low cycles), 1 selects a high
> > +	 * default level (HLPERIOD counts high cycles).
> > +	 */
> > +	if (high)
> > +		pwm_polarity |= BIT(pwm->hwpwm);
> > +	else
> > +		pwm_polarity &= ~BIT(pwm->hwpwm);
> > +
> > +	writel(pwm_polarity, ddata->base + SG2044_PWM_POLARITY);
> > +}
> > +
> > +static int pwm_cv1800b_set_dutycycle(struct pwm_chip *chip, struct pwm_device *pwm,
> > +				     const struct pwm_state *state)
> > +{
> > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > +	u32 hlperiod_ticks;
> > +	u32 period_ticks;
> > +	u64 ticks;
> > +
> > +	/*
> > +	 * Duration of High level (duty_cycle) = HLPERIOD x Period_of_input_clk
> > +	 * Duration of One Cycle (period) = PERIOD x Period_of_input_clk
> > +	 *
> > +	 * Different from sg2042, cv1800b has max of 30 bits and PERIOD must be
> > +	 * strictly greater than HLPERIOD. The shortest representable period is
> > +	 * two input clock cycles; reject anything shorter instead of rounding
> > +	 * it up.
> > +	 */
> > +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->period, NSEC_PER_SEC);
> > +	period_ticks = min_t(u64, ticks, CV1800B_PWM_MAX_PERIOD);
> > +	if (period_ticks < CV1800B_PWM_MIN_PERIOD)
> > +		return -EINVAL;
> > +
> > +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->duty_cycle, NSEC_PER_SEC);
> > +	hlperiod_ticks = min_t(u64, ticks, period_ticks - 1);
> > +
> > +	dev_dbg(pwmchip_parent(chip), "chan[%u]: ENABLE=%u, PERIOD=%u, HLPERIOD=%u, POLARITY=%u\n",
> > +		pwm->hwpwm, state->enabled, period_ticks, hlperiod_ticks, state->polarity);
> > +
> > +	pwm_sg2042_config(ddata, pwm->hwpwm, period_ticks, hlperiod_ticks);
> > +
> > +	return 0;
> > +}
> > +
> > +static int pwm_cv1800b_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> > +			     const struct pwm_state *state)
> > +{
> > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > +	bool high = state->polarity == PWM_POLARITY_NORMAL;
> > +	bool running = pwm_sg2044_get_outputen(ddata, pwm);
> > +	int ret;
> > +
> > +	if (!state->enabled) {
> > +		/*
> > +		 * While the counter is stopped the pin is parked at the level
> > +		 * selected by POLARITY, i.e. at the level the waveform starts
> > +		 * with. Emitting the inactive level would require changing
> > +		 * POLARITY, which would make the polarity read back from the
> > +		 * hardware differ from the requested one. Disable the output
> > +		 * instead.
> > +		 */
> > +		pwm_sg2044_set_outputen(ddata, pwm, false);
> > +		pwm_sg2044_set_outputdir(ddata, pwm, false);
> > +
> > +		return 0;
> > +	}
> > +
> > +	ret = pwm_cv1800b_set_dutycycle(chip, pwm, state);
> > +	if (ret)
> > +		return ret;
> > +
> > +	pwm_cv1800b_set_polarity(ddata, pwm, high);
> > +
> > +	if (!running) {
> > +		pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> > +		pwm_sg2044_set_outputdir(ddata, pwm, true);
> > +		pwm_sg2044_set_outputen(ddata, pwm, true);
> > +
> > +		return 0;
> > +	}
> > +
> > +	/*
> > +	 * Write 1 and then 0 to PWMUPDATE[n] to latch new HLPERIOD/PERIOD
> > +	 * values while the channel is running.
> > +	 */
> > +	pwm_cv1800b_set_pwmupdate(ddata, pwm, true);
> > +	pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> > +
> > +	return 0;
> > +}
> > +
> > +static const struct sg2042_chip_data cv1800b_chip_data = {
> > +	.ops = {
> > +		.apply = pwm_cv1800b_apply,
> > +		.get_state = pwm_cv1800b_get_state,
> > +	},
> > +};
> > +
> >   static const struct sg2042_chip_data sg2042_chip_data = {
> >   	.ops = {
> >   		.apply = pwm_sg2042_apply,
> > @@ -224,6 +410,9 @@ static const struct sg2042_chip_data sg2044_chip_data = {
> >   static const struct of_device_id sg2042_pwm_ids[] = {
> >   	{
> > +		.compatible = "sophgo,cv1800b-pwm",
> > +		.data = &cv1800b_chip_data,
> > +	}, {
> >   		.compatible = "sophgo,sg2042-pwm",
> >   		.data = &sg2042_chip_data,
> >   	}, {
> > @@ -296,5 +485,5 @@ module_platform_driver(pwm_sg2042_driver);
> >   MODULE_AUTHOR("Chen Wang");
> >   MODULE_AUTHOR("Longbin Li <looong.bin@gmail.com>");
> You can add your name as author here.

Will do on V2, thanks!

> > -MODULE_DESCRIPTION("Sophgo SG2042 PWM driver");
> > +MODULE_DESCRIPTION("Sophgo SG2042/SG2044/CV1800B PWM driver");
> >   MODULE_LICENSE("GPL");
> 
> Others LGTM
> 
> Reviewed-by: Chen Wang <chen.wang@linux.dev>
> 
> 

Best regards,
-- 
Hiago
