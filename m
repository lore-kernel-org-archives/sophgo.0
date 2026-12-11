Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=hzUXUwC/tvAtuROb1F/jK5giu7mFliXzkw1vNIX78qO20qk2HIyxzyZVf7g87sZFxwNO
	 HAEiV3m2N72RYUz+tXl1xds6Ei4+nJu9cRG8UwscXdZfeC0YJD3AoS5PVXjPDoIB8l4NU
	 4/qorvYSUhfWbMBVTGvKcSpDlonPVkTWzde8syQl7xfHi6yNsiSMdXDBU2LOz2U5yf7UO
	 WY7azAL4/5g/BJwULvIEwn9+ncGU82rs4UxuRFoYwDfa2gjzelgX1rGsA72JcdpmazvzU
	 DrtzuIYF5U305DisCo7yKoCLd5N3uwAZWVSYLbqaJNt9HTNxyUrAysxEuiyYAJYBiGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=VaoLdeB6XiNFOiFraIZItfua9Gpc1SUU7WPIVRAc4SFjAHsVJTal8c69pVT0/wZ1oRwI
	 vNdtKjvxgYcpft7GcNqs3OC1eTlxVUEA2B+cksNkIrMTrJ4+951UsVxLJyRTZ+EEBKp4b
	 kAGlwcNfBfT/I3TNCL6st9w8svPt/WqbRXafacB7z5EQ64rB7F++35oDsWXFeNEvZThym
	 9SPEbPznOjXIWeSgzpTCk0e45mjFvw71fj0jTejOKEim6Jhsspq0GCbTUSodItOfuXWHc
	 ruHq+ieQVCviuVHoVGexj82M/0/phgF2N29ReXzNIY6SVTyQZFOM0YvZ+XY7IcGCi+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SICU1Dlc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5979606A327
	for <sophgo@lists.linux.dev>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5979606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SICU1Dlc
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55d67e5a29so65868366b.3
        for <sophgo@lists.linux.dev>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=pjiIt0UPahjC3fKh3qwy+4ANJkfftJGt9Nt/bN8sxrI8YCxs+8pgcZisgdBML0z5JY
         Zup6SoMjKu99kM8VvjFqlhOTUiKIOsDJMxxJbfmbAECPLi7AOtpftoES3sPpKgHW0ONl
         WurSEzfibw0VgoeMTPT5piJNXsYB2dooQtHLn0m4q3qRf0rRxQU71dGSvGs1aAOHRp3+
         9itLCBzqWncKAFufoHswCk5jXtfgYZ28inBtJLbU+BB16Q3xvHkYA14Qult7c0hGapFw
         JNiUyqe2gB5l/2oXvpHWKMNHcgmgWXBMN2KbnwGoQ6Q35NnXNNm1VTAi5Zf+tT/BkyiO
         Twbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=Kbdk/na0T4SCekyFqE55WDvEOfKmrBlRiCIFRl1/5j4=;
        b=WfOekiqOcyH673KRENy5H/dwDJR5tPr+GSKT9JNP71TioI4WxbffvbKUpV+6UfWGPA
         vZ8WCee0PBiXgy4yDuijwuFpnZjxeYRVZfnLTdy4/AGykfJWYb+s2F7RJekzhAZZgouA
         KEUL3mvsgkJePjO4IXwZov6T6nfpRhSgWR0UvUXJEpc0PmdpR06XMpOKkDRRXMJwnNlL
         SJp01P018+f/e6ohLIn4mAwbOGb7YcTP5kjEKCV9a/QgoUTr1kg2PXwaBCNtcYw2oZtM
         P1mTcwzJDp+/VRLTyTWMZI2n5Zpxe6+wUYjL7Xb2LZwjRtvLDLt5Y5c6W07OP7p833Dk
         zRhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=SICU1DlcOUCGVFGPrSLD/H8TR1sTS7GDyDs0frTx5niRSNwb3Or4yKVJvpj5rWelEp
         avlI8gqrUXBmLA03S+MMi5J8nTB6BQ83bJH9cI9nxHnYL8kLjdy/yb7bxGjXv35VVhoP
         zS78nz4wO3RuXiLy+xQYzyOlSSmv+MdBtwKp3t5V+KcyrWskeiNemTxbDABzQ8OTPBiQ
         z4mmgLuCVtMCqOhCX2HwZj+Jd3WXhEMP1ncaPI7wJ3FufkMxjVCcjNNxomBDtHpG6pRB
         KMgyFkHYDJD3zbUBCBf6bB5TPRa0zeUTepFS3JxKGy0xOtOHR7gVFOmgvuHFJVHpUev6
         ltnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=jjVb2ItG50QFYgd3ekW/xVAj92W91shjeuz+57taCjF4qQzqQZst7NFBB21tC35Ul3
         wO8Qp520GmwSJCM9gPFAgJy/HnsJcGqLTIvBj9hXJirdy0KkeFAZYYW4qawwvjJmfQht
         j5rCwMd3d5AkUg+QKLSVWKML0DvZAeEfiaUlE+i92xBuTChH2VLgQUYkhJVpbflA1L/B
         kIwThlCdfTdyv/9jdiUsQNJe3IlSXHrkq2TRMaszWnhWdWWsrdO8VWVBtK9kWtK47Eoz
         0h5iI+cGzEWun0JjmCFTKrHYWUWk97zuK93bwbyLynbmPVY0YtCa8PlhL8awMaRzDWh7
         VrDQ==
X-Forwarded-Encrypted: i=1; AL+hErHTekXEY8zx2sfDUC75rcjnTYAvsW7mzW6C03aIBUIv8vJ+uBNoknXMhA0VhvkeYSuLCurzlDA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGe2ShDfgnOjqf4PrBNK28UZCChvUrWXtrIOT4A1JIZJyyY/KnS
	zvgiUBFohaTvPfWlVyKjgqLzydyTrMqfbuUlkPwG679L0tNYwhrHJURG6mWJSxE3SK380tzN+TT
	TTgWO2Q5IZegbb5iIlcq5RYvBPFF6R75CQHA2oojyyQ==
X-Gm-Gg: AZFdTZe2eJMRsOcjPX2zpwV42SnTCuvCpQdXMiOLMBN2RhuyljwJ9RzsMJkgcDal1J1
	T5cpnjNhjfkQUdYacNpP/Xo75hwdywEnxLgB+63MeWeK+DPC/6EI7/jvOTICUDmyKQqlWfiOEjX
	dSomJGRfy+5x5U8Y5zQXxQJc7Uqd+5G9AMN9yAVA9Uml39p1uxmzXdvHwP++1qBqOaiVN740/P7
	uzkdLlZRYXjSHQufdA/g7CrBdueJ4S8W4g99DT8dGhUs5kMVEg+YVs8nq4ERPw5BpYf0tmD1HsG
	mtwCh2X1sp8j+I/EZq3GX/89pr76P1y2Ipm3gLTihuyHWqJkPPxX4kW+dpK6HgO2NUEX+knOfje
	Omy1PlTK6khO5vLl2V0bFVa2faUMusOEmv6zX2UMRGZDGkrG8Zt7/hRDM70LFGrTeyMgBYV5qxw
	oUL75rmyQz3pU7cJU=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
