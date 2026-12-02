Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187518;
	b=lAFY0NhB7yAXpyvgnBPbbLAxyyuk2/yeMOQiFfGb/ZhIuSS28WoC6BLrPsrkFRAYH/Vz
	 BW96h7BiYYIYI88V87Zp5X8FUSf/bE3USpnWLK5BNb7M0325qtNzMPNiaJhHb6FDizl15
	 wPpP/1uJvmYggiZ9I3aBUbzVSQuCT0JGF/KEBSU2Vs2LfFZsR4DPICnf/DzqRDGJghzJR
	 mBvNOcLx/SH9rlUh3bwhr+deJ4xohn1fvfIop9vxwM/02MqgHc4mKQBh3Ktu560kKy6uu
	 97UVBwLBhatLSdFTgTv2ZYmFTHtafCy0aAUc1iKJd8Kv3MKrpjHseNbyui1q4hbD3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=R6TiXRYGSokOf1d8SuL5f+FfDbNr1phzvVHJmxi53is=;
	b=n2rn4Z6MOtdpthm02FFXkTtuYGrAYSoQbJ3Zpfg4naP9dJGbDFeYOx//XLnu6xOef2dt
	 c3Ni3blUEuNN1zIOA0syS7d4Q6L8UzjNuP4717bH4K0xerRjhMNsrR9NIa4umObVk8nOn
	 qiFtN5VEqDocVUiz/Kqcl9w+SNGvV2AYqhqhVdoeF74V8Juu3JaJDXMu7x/vWvIwjWEuE
	 OwFDObMtSWlffYCo3U7MDsZmgJ1D8TxNHSm2CAPRRXVsR8h448okebw49MZAESsK2kWNN
	 PXQAflnOfnjxKl/SFsyt6PeK637MZsUqeX82LjsDua2MZq0NcR7Riv529vTuPR+HJng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQx1A2Yo;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EEB606A322
	for <sophgo@lists.linux.dev>; Wed,  2 Dec 2026 04:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQx1A2Yo
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b904d10882so5228513b3a.0
        for <sophgo@lists.linux.dev>; Tue, 01 Dec 2026 20:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796187517; x=1796792317; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6TiXRYGSokOf1d8SuL5f+FfDbNr1phzvVHJmxi53is=;
        b=SQx1A2YodTcPcbbbsRARODQgzvC3rZueaMEV5QlzGD2zdcGFiy9mc/KHdLwa3ppF7b
         vOAdZWzYj0ZE56MGFsbejHjZK09ixbLUOURzN3q+AXhd+heaLu1zdibLAcJhvMuPqjFl
         z+AN4+Q3ad+Ee2fIOI363N0SGW4FYl57GAqRgVptdkevdlXOhvV2Tiqq0/zxTNvqUmZL
         DZARqrvQqe5qYHe5Zgtt93LNa8QFs1n9XvBLqKNil3Ktb5xafQDDlkOFWHnP5JM9wdj7
         K4uYKTEIaGxQzxHYpffSt7+MxOIoL1XAp08mj6Jdvu3EdopO1+ceS3Y9eNBPbywJ/i4U
         jlAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187517; x=1796792317;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6TiXRYGSokOf1d8SuL5f+FfDbNr1phzvVHJmxi53is=;
        b=jxHie3yN+U7L45WWJqewZFdqfVdP8EzUTqlXlglzlDp/L9NyBnffOZGtYUAWxaS6pP
         zmbvjehwlIPJKeAUv+LkVNlRWhfXdgkKhrw6CsSEBveXtJHdhE1GvZF/WvzFU8ldQaOk
         XGqE1tPH/ObhKItyty4266YQzWs1k39pLYjq0A+nODSE4D8m9i5wKrt/JZeb9YROp69J
         qTM0e80Ifc4yRA8KUQS+ICytO5u8VEu4ludD/RNeGyYh3VrKKZJjFlBf63i4L0tdu8G8
         MZTdM0jvM5SySnzCSfANtxqxHCQb9rcLFoRm/HOHcWw9Gig9grCsEobJJ1R3v0M0iG+p
         Rgmg==
X-Forwarded-Encrypted: i=1; AL+hErFhWM7PXkXlJ7LF/LiqWIzve2Xoe4ukgaxt5zE9O4WYtUqTAl+in+zYS1KtImB2ZphwI2OkwRw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ed0cyNFehAA5bNeQ1Rz+bj7HaLf4efrKh4UBSOG6GbVp7UGut
	xQtPSJWLe0HD4qVfjIzZQa1E5aa8NTDVbo9+iXrO1bTPzunWO0zJVLad
X-Gm-Gg: AZFdTZfJoSYo2Qe9aGD3Qi0/Q6bX+6kxU89Lj9HzdNDwozu2/JwU/BByyYOLPBN3c1K
	gESRI8czu2rewkbttjiBFdMP+NllCbkWxw7v51bXSu492R0WX9bokrRXvWNev+DWx7+SSbCfBRI
	C42QLsqOSAEQwYg1TEh1GnnPGKaW+DIBak74oBKrXH96QibRT/9deu5cep4kFA7+4BNl5pCzyth
	RrYo8lN2wMRXi+lzSED1NovHYSPOcwdYVtJ9FimUh/OEFa3NWIOr5Gixho1f0iqRHn2aaec7Fz2
	B09myKfie0ZhiqWreymZsyQ5GwadfjjuWGnzrhYjyHQFD+0iKsEkgz0VtousW7rVhqMLdQtUyTl
	saY84nOPzb9OjIpsVHtUsdEY2nJm4CIQBGbhJA23wXIPsc3yZQOfRXFjzBG3ScQY6k+xC7j+taE
	d2d6DqDwBSHEVzMiPv2HMw7LKRdnCMj9WDXQN9dqsCBP1GMOiJxOEpu5kPe9itGJ5huUZvfwe6D
	HiJn5UwuZhZy+Mj3ihNXl9eXmJmtvdqAlVKXr7cYeqnNS7YA4wbMK6hLdywk+uBhnD1r+j9Vnal
	h5tM7tob4l2to8rWI2lwENY9gQ==
X-Received: by 2002:a05:6a20:ce1e:b0:408:5b82:aef7 with SMTP id adf61e73a8af0-4085b82b04cmr18529417637.2.1796187517269;
        Tue, 01 Dec 2026 20:58:37 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm21125128a12.13.2026.12.01.20.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:58:36 -0800 (PST)
Date: Wed, 2 Dec 2026 12:58:32 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Hiago De Franco <hfranco@baylibre.com>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
	devicetree@vger.kernel.org, sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH v2 2/3] pwm: sophgo-sg2042: add support for CV1800B
Message-ID: <aw-j3Bm7XOnikV82@inochi.infowork>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
 <20261201-milkv-duo-pwm-v2-2-8878b93f0db9@baylibre.com>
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
In-Reply-To: <20261201-milkv-duo-pwm-v2-2-8878b93f0db9@baylibre.com>

On Tue, Dec 01, 2026 at 11:41:41AM -0300, Hiago De Franco wrote:
> The CV1800B SoC embeds four instances of a PWM controller derived from
> the one found on the SG2042 and SG2044 SoCs. The register layout is
> mostly the same, but there are some differences handled by this patch:
> 
> - PERIOD and HLPERIOD are 30 bits wide and PERIOD must be strictly
>   greater than HLPERIOD. As a consequence, a 100% duty cycle cannot be
>   represented and the period must be at least two input clock cycles.
> - The meaning of the POLARITY bit is inverted compared to the SG2044:
>   0 selects a low default level and 1 a high default level.
> - A polarity change takes effect immediately, even while the channel is
>   running.
> - New values written to HLPERIOD/PERIOD while the channel is running are
>   only latched after a 0 -> 1 -> 0 sequence on the PWMUPDATE bit.
> - When the counter is stopped, the pin is parked at the level selected by
>   POLARITY. Emitting the inactive level would require changing POLARITY,
>   which would make the polarity read back from the hardware differ from the
>   requested one, so the driver disables the output instead.
> 

IIRC, these things are also true on SG2044 except for the point 2. 
I am not sure whether the difference 2 is due the board design of
SG2044. I will try to ask for the vendor to confirm it. Besides
this, I think you should make your change minimum and find how to
reuse existing code.

Note: Not all the features are used in SG2044, only things that are
necessary are applied to this driver. In my knowledge, they are
the same one and should not have too many differences.

Regards,
Inochi

> Add a dedicated set of pwm_ops for the CV1800B to take these differences
> into account, and update the module description accordingly. Update the
> Kconfig entry to describe all the SoCs supported by the driver,
> including the already supported SG2044.
> 
> This was tested on Milk-V Duo with a logic analyzer (GP4/pwm1 ch1).
> 
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> Reviewed-by: Chen Wang <chen.wang@linux.dev>
> ---
>  drivers/pwm/Kconfig             |   7 +-
>  drivers/pwm/pwm-sophgo-sg2042.c | 202 ++++++++++++++++++++++++++++++++++++++--
>  2 files changed, 200 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> index 729776086879030d206c3f0e65aee51212ff9888..877d5bfa0bb071ff6ca4e57d7835cfd584e81949 100644
> --- a/drivers/pwm/Kconfig
> +++ b/drivers/pwm/Kconfig
> @@ -671,11 +671,12 @@ config PWM_SL28CPLD
>  	  will be called pwm-sl28cpld.
>  
>  config PWM_SOPHGO_SG2042
> -	tristate "Sophgo SG2042 PWM support"
> +	tristate "Sophgo SG2042/SG2044/CV1800B PWM support"
>  	depends on ARCH_SOPHGO || COMPILE_TEST
>  	help
> -	  PWM driver for the PWM controller on Sophgo SG2042 SoC. The PWM
> -	  controller supports outputing 4 channels of PWM waveforms.
> +	  PWM driver for the PWM controller on Sophgo SG2042, SG2044 and
> +	  CV1800B SoCs. Each controller supports 4 channels of PWM
> +	  waveforms.
>  
>  	  To compile this driver as a module, choose M here: the module
>  	  will be called pwm_sophgo_sg2042.
> diff --git a/drivers/pwm/pwm-sophgo-sg2042.c b/drivers/pwm/pwm-sophgo-sg2042.c
> index 0b6461172e6ab5819352adfaba40c7bbaf3e7e11..77a9ad695dcc5da5decfe935c0002ec3dfda63ce 100644
> --- a/drivers/pwm/pwm-sophgo-sg2042.c
> +++ b/drivers/pwm/pwm-sophgo-sg2042.c
> @@ -1,21 +1,30 @@
>  // SPDX-License-Identifier: GPL-2.0
>  /*
> - * Sophgo SG2042 PWM Controller Driver
> + * Sophgo SG2042/SG2044/CV1800B PWM Controller Driver
>   *
>   * Copyright (C) 2024 Sophgo Technology Inc.
>   * Copyright (C) 2024 Chen Wang <unicorn_wang@outlook.com>
>   *
>   * Limitations:
> - * - After reset, the output of the PWM channel is always high.
> + * - After reset, the output of the SG2042 PWM channel is always high.
>   *   The value of HLPERIOD/PERIOD is 0.
>   * - When HLPERIOD or PERIOD is reconfigured, PWM will start to
>   *   output waveforms with the new configuration after completing
>   *   the running period.
> - * - When PERIOD and HLPERIOD is set to 0, the PWM wave output will
> + * - When PERIOD and HLPERIOD is set to 0, the SG2042 PWM wave output will
>   *   be stopped and the output is pulled to high.
> - * - SG2044 supports both polarities, SG2042 only normal polarity.
> - * See the datasheet [1] for more details.
> + * - SG2044 and CV1800B support both polarities, SG2042 only normal polarity.
> + * - On CV1800B the pin is parked at the level selected by POLARITY while the
> + *   counter is stopped. Emitting the inactive level would require changing
> + *   POLARITY, so the driver disables the output (input mode) instead.
> + * - On CV1800B a polarity change takes effect immediately, even while the
> + *   channel is running.
> + * - On CV1800B a 100% duty cycle is not representable. It is rounded down to
> + *   one input clock cycle less than the period.
> + * - On CV1800B the period must be at least 2 input clock cycles.
> + * See the datasheets [1] and [2] for more details.
>   * [1]:https://github.com/sophgo/sophgo-doc/tree/main/SG2042/TRM
> + * [2]:https://github.com/sophgo/sophgo-doc/tree/main/SG200X/TRM
>   */
>  
>  #include <linux/clk.h>
> @@ -44,10 +53,14 @@
>  
>  #define SG2044_PWM_POLARITY		0x40
>  #define SG2044_PWM_PWMSTART		0x44
> +#define SG2044_PWM_PWMUPDATE		0x4c
>  #define SG2044_PWM_OE			0xd0
>  
>  #define SG2042_PWM_CHANNELNUM	4
>  
> +#define CV1800B_PWM_MAX_PERIOD	GENMASK(29, 0)
> +#define CV1800B_PWM_MIN_PERIOD	2
> +
>  /**
>   * struct sg2042_pwm_ddata - private driver data
>   * @base:		base address of mapped PWM registers
> @@ -155,6 +168,14 @@ static void pwm_sg2044_set_outputen(struct sg2042_pwm_ddata *ddata, struct pwm_d
>  	writel(pwmstart, ddata->base + SG2044_PWM_PWMSTART);
>  }
>  
> +static bool pwm_sg2044_get_outputen(struct sg2042_pwm_ddata *ddata,
> +				    struct pwm_device *pwm)
> +{
> +	u32 pwmstart = readl(ddata->base + SG2044_PWM_PWMSTART);
> +
> +	return !!(pwmstart & BIT(pwm->hwpwm));
> +}
> +
>  static void pwm_sg2044_set_outputdir(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
>  				     bool enabled)
>  {
> @@ -208,6 +229,171 @@ static int pwm_sg2044_apply(struct pwm_chip *chip, struct pwm_device *pwm,
>  	return 0;
>  }
>  
> +static int pwm_cv1800b_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
> +				 struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	unsigned int chan = pwm->hwpwm;
> +	u32 hlperiod_ticks;
> +	u32 period_ticks;
> +	u32 pwm_polarity;
> +
> +	/* PWMSTART is set to 1 while the channel is running. */
> +	state->enabled = pwm_sg2044_get_outputen(ddata, pwm);
> +
> +	period_ticks = readl(ddata->base + SG2042_PWM_PERIOD(chan));
> +	hlperiod_ticks = readl(ddata->base + SG2042_PWM_HLPERIOD(chan));
> +
> +	if (!period_ticks) {
> +		/*
> +		 * No waveform is configured, so don't report a duty_cycle
> +		 * larger than the period.
> +		 */
> +		state->enabled = false;
> +		state->period = 0;
> +		state->duty_cycle = 0;
> +	} else {
> +		if (hlperiod_ticks >= period_ticks)
> +			hlperiod_ticks = period_ticks - 1;
> +
> +		state->period = DIV_ROUND_UP_ULL((u64)period_ticks * NSEC_PER_SEC,
> +						 ddata->clk_rate_hz);
> +		state->duty_cycle = DIV_ROUND_UP_ULL((u64)hlperiod_ticks * NSEC_PER_SEC,
> +						     ddata->clk_rate_hz);
> +	}
> +
> +	pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> +
> +	/*
> +	 * Without a configured waveform POLARITY has no meaning, so report the
> +	 * neutral default instead of the register's reset value.
> +	 */
> +	if (period_ticks && !(pwm_polarity & BIT(chan)))
> +		state->polarity = PWM_POLARITY_INVERSED;
> +	else
> +		state->polarity = PWM_POLARITY_NORMAL;
> +
> +	return 0;
> +}
> +
> +static void pwm_cv1800b_set_pwmupdate(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> +				      bool enable)
> +{
> +	u32 pwm_update = readl(ddata->base + SG2044_PWM_PWMUPDATE);
> +
> +	if (enable)
> +		pwm_update |= BIT(pwm->hwpwm);
> +	else
> +		pwm_update &= ~BIT(pwm->hwpwm);
> +
> +	writel(pwm_update, ddata->base + SG2044_PWM_PWMUPDATE);
> +}
> +
> +static void pwm_cv1800b_set_polarity(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> +				     bool high)
> +{
> +	u32 pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> +
> +	/*
> +	 * POLARITY on CV1800B is the opposite of SG2044: 0 selects a low
> +	 * default level (HLPERIOD counts low cycles), 1 selects a high
> +	 * default level (HLPERIOD counts high cycles).
> +	 */
> +	if (high)
> +		pwm_polarity |= BIT(pwm->hwpwm);
> +	else
> +		pwm_polarity &= ~BIT(pwm->hwpwm);
> +
> +	writel(pwm_polarity, ddata->base + SG2044_PWM_POLARITY);
> +}
> +
> +static int pwm_cv1800b_set_dutycycle(struct pwm_chip *chip, struct pwm_device *pwm,
> +				     const struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	u32 hlperiod_ticks;
> +	u32 period_ticks;
> +	u64 ticks;
> +
> +	/*
> +	 * Duration of High level (duty_cycle) = HLPERIOD x Period_of_input_clk
> +	 * Duration of One Cycle (period) = PERIOD x Period_of_input_clk
> +	 *
> +	 * Different from sg2042, cv1800b has max of 30 bits and PERIOD must be
> +	 * strictly greater than HLPERIOD. The shortest representable period is
> +	 * two input clock cycles; reject anything shorter instead of rounding
> +	 * it up.
> +	 */
> +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->period, NSEC_PER_SEC);
> +	period_ticks = min_t(u64, ticks, CV1800B_PWM_MAX_PERIOD);
> +	if (period_ticks < CV1800B_PWM_MIN_PERIOD)
> +		return -EINVAL;
> +
> +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->duty_cycle, NSEC_PER_SEC);
> +	hlperiod_ticks = min_t(u64, ticks, period_ticks - 1);
> +
> +	dev_dbg(pwmchip_parent(chip), "chan[%u]: ENABLE=%u, PERIOD=%u, HLPERIOD=%u, POLARITY=%u\n",
> +		pwm->hwpwm, state->enabled, period_ticks, hlperiod_ticks, state->polarity);
> +
> +	pwm_sg2042_config(ddata, pwm->hwpwm, period_ticks, hlperiod_ticks);
> +
> +	return 0;
> +}
> +
> +static int pwm_cv1800b_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> +			     const struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	bool high = state->polarity == PWM_POLARITY_NORMAL;
> +	bool running = pwm_sg2044_get_outputen(ddata, pwm);
> +	int ret;
> +
> +	if (!state->enabled) {
> +		/*
> +		 * While the counter is stopped the pin is parked at the level
> +		 * selected by POLARITY, i.e. at the level the waveform starts
> +		 * with. Emitting the inactive level would require changing
> +		 * POLARITY, which would make the polarity read back from the
> +		 * hardware differ from the requested one. Disable the output
> +		 * instead.
> +		 */
> +		pwm_sg2044_set_outputen(ddata, pwm, false);
> +		pwm_sg2044_set_outputdir(ddata, pwm, false);
> +
> +		return 0;
> +	}
> +
> +	ret = pwm_cv1800b_set_dutycycle(chip, pwm, state);
> +	if (ret)
> +		return ret;
> +
> +	pwm_cv1800b_set_polarity(ddata, pwm, high);
> +
> +	if (!running) {
> +		pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> +		pwm_sg2044_set_outputdir(ddata, pwm, true);
> +		pwm_sg2044_set_outputen(ddata, pwm, true);
> +
> +		return 0;
> +	}
> +
> +	/*
> +	 * Write 1 and then 0 to PWMUPDATE[n] to latch new HLPERIOD/PERIOD
> +	 * values while the channel is running.
> +	 */
> +	pwm_cv1800b_set_pwmupdate(ddata, pwm, true);
> +	pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> +
> +	return 0;
> +}
> +
> +static const struct sg2042_chip_data cv1800b_chip_data = {
> +	.ops = {
> +		.apply = pwm_cv1800b_apply,
> +		.get_state = pwm_cv1800b_get_state,
> +	},
> +};
> +
>  static const struct sg2042_chip_data sg2042_chip_data = {
>  	.ops = {
>  		.apply = pwm_sg2042_apply,
> @@ -224,6 +410,9 @@ static const struct sg2042_chip_data sg2044_chip_data = {
>  
>  static const struct of_device_id sg2042_pwm_ids[] = {
>  	{
> +		.compatible = "sophgo,cv1800b-pwm",
> +		.data = &cv1800b_chip_data,
> +	}, {
>  		.compatible = "sophgo,sg2042-pwm",
>  		.data = &sg2042_chip_data,
>  	}, {
> @@ -296,5 +485,6 @@ module_platform_driver(pwm_sg2042_driver);
>  
>  MODULE_AUTHOR("Chen Wang");
>  MODULE_AUTHOR("Longbin Li <looong.bin@gmail.com>");
> -MODULE_DESCRIPTION("Sophgo SG2042 PWM driver");
> +MODULE_AUTHOR("Hiago De Franco <hfranco@baylibre.com>");
> +MODULE_DESCRIPTION("Sophgo SG2042/SG2044/CV1800B PWM driver");
>  MODULE_LICENSE("GPL");
> 
> -- 
> 2.47.3
> 
