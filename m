Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107938;
	b=zZ5B5eUTrausXYXcx4QHLN+9foDfzdJk48N0iap8PEMyh03u2RxOLjV2ElOExEfgJqiU
	 N2GJmDJ/syCy42bKN54l+HFyag4JANZ5mMsBVKoSiHHAATQhTMo87bhmfiEBcwYR/aQiR
	 Gf7Ql4lZYq8wm4Hc7t9o4063nExrHLtKwKSGHuq0iRiWrtc3qAeWDrgjYkz0ScqmHgrxg
	 IZ2q/n3pzrrgHNQWnicHiHrUO9IylUyxBNqu+DCPZVkv6mvMaWfjE/YEAGmjNRz0EN4Sx
	 BmIX6e8/0fLUnZ/bFU4jexhMtdrq9y+h+M5VQ/srCLbloYJmUKM9upj1wpfIus/qmlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
	b=s1lg1Akpr2qaHOCjJF2IX3zKGAdorK5mVbtGcd7xQP2KkDV+hYeijJrc5eEzdFtpFALe
	 imDfsZi1GE56w+qOt1nbB7lPE5XiGPmMTPFMr33HAehbPmRLajA91fi6KXY140Z00YIiF
	 rpHB2y32PBs56F4y9c4ZrMi/PhrrxjcG0cjPdiWfaJHct2Z7e3sPF83ZQUy+ViT+d0JEj
	 +d6F9GZzjNJxB1g93NxHAboDfHuJeSoiBY9UPBa79urBfNP52/Ro9TgDXSCXItezPZIDV
	 ADrbz6vKYsgej1O8gdpp8Ue63tPqsuBt02Zm+xq+jZ4649qTAQpKIC3vq5gMX4XLaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5ds7fom;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE58606A321
	for <sophgo@lists.linux.dev>; Thu, 24 Dec 2026 10:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE58606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5ds7fom
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f717c96531so17196625ad.3
        for <sophgo@lists.linux.dev>; Thu, 24 Dec 2026 02:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107938; x=1798712738; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=Z5ds7fomdeLXnpxK2xIjqKBRsHjv0ToQEA6gKUYti5WHxepNiWgopUlGMEAaB6rFQ/
         yPBFCwRwqXzmadmXpIyynoMUNwCt2cpwXkWjY5ME5OuIVhtUMYKtSADZr57bxqUGZzP3
         d33KdtcXTpct7fv0C5c/ojpL90CGnE0V6weykEh1An/BJ9rGE2Bx3IWlH97hQ2r+S9cF
         D4innPmGSP+RySz7mBUf/Hpb3hXxLro+w79ZM/VxY1D4fKw3dFHBc2osyKiapahpNYnn
         nODoxwqgXGR8CdlqW51szxPOnaJJ6kOC3sh3I35AqI0nzW22QEIbb05yuWfCg3bwepyd
         03gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107938; x=1798712738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=tKfEFGVkrhdaRRSTNL8ZD3R6mA9NAPsQ4jiMhD9uWpIe7DnY1k36OOWchLyLDuznIy
         cPmejsdtTGrnEDoCmCubX/fMPDxYsnXSaBFXm/2/WNdDHrna+PRS09QsjXGnAm/ERJE4
         JM0VMlwTKZiOZvQ36Vqhix/KGSLEZowqUeH734i+ffDsioSlrykcB84qZgqsn9tn8lqB
         OXOWg9pKBs8fOvE4CzlQXWVKVW2XvnqovfRxw0asMegs1DWR5l91qtngTBxeMdXe5BVW
         wx4BQJFGxg1ZOpiaI1zBmc8FkFYOjBZmIvMtAtdP4m2u0mPv+OT/I0wgNeuVT2dtGuSk
         NLqQ==
X-Forwarded-Encrypted: i=1; AL+hErFUfAG370iS2M7k1TzJnWfkvLM4+jA69kuvbODeT9YlAxTUqpSYFijtfoH82lvCHaDLrp1MCdk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHd5G3p70dTrMi4mOzIDgCmsBCOddugQ/WJqmfjT1AKC0nWJwiX
	CNT0A/YU6ER4k05IIMMLS2eXv3oYIqCd5YmqWUgQDUDsGdYplHw9A88a
X-Gm-Gg: AZFdTZfughpgK1TqBG0htIlDr3prYQMFl+Ign/kk2aEfMMue5Lly+W3oYnh+SZdk8N5
	5pno11LVjC+Pm6vuFl6IFKNtUJV/XaPRIb0ZMU+7HpiwC7VYKPywCsZnUHkxQZI1H+L5rUQjWxs
	XYYjaoNc6hjehkDSfGasPS6OgOqAVvFnIrytsiowT/Um7ypP66WFh9T4ZrPT5pKjlXK6X4mQM11
	J1BEL7o2JWOxHy/lZkVtDXzwJvEXhwFtD1aqWOcm0IhFs0kHIBmCP2afD8S8aNtt23XxwOpiZhV
	a2rccrfNDv4/PulUus8Ag7Du9seMdFvIG606hbQUB215+raS6+ZWY17Q1Znpy04y6NxVUeW6c07
	CC2/ctIB5houNUwzkoo6QlQFFnFraUVBD4uOHY0NKJrraY9Zz1W1ZGuk7nzt8b8+gljeOq05aqu
	0ELIRr8TX1+XkfWqpmywt8IO4kJIewbVBESv2Tu2i/hCPnfPXby8A0S8Q2EQsVVZfcNzLxpyWod
	iJL2wYiwDR+eSR5IsmIQQjnW1CdgFljV6kWOAatWWO4LDvK+Rn23gDrzLGbqHlXa03sbjPEeJVs
	qOuvQYx+XFlqThxn1/UPHIQsHDZuYGj1V7v4TMGBChIqJdC8TayZ7+7qwyuw6qtUmz4+YxR7dr/
	sCk0=
X-Received: by 2002:a17:903:94b:b0:2f7:6f9a:34ea with SMTP id d9443c01a7336-2f77210e8ecmr64413175ad.14.1798107937280;
        Thu, 24 Dec 2026 02:25:37 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm113540055ad.52.2026.12.24.02.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:25:36 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
Date: Thu, 24 Dec 2026 18:25:30 +0800
Message-ID: <20261224102531.2999727-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224-sloppy-stoat-of-joy-8d669b@quoll>
References: 
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

On Thu, 24 Dec 2026 11:10:33 +0100 Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
> > Allow each SG2042 PCIe host controller to specify its local NUMA node.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
> > --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > @@ -34,6 +34,10 @@ properties:
> >  
> >    msi-parent: true
> >  
> > +  numa-node-id:
> 
> : true
> 
> You do not need to redefine standard properties.

It seems this was previously described in numa.txt,
but that file appears to be completely gone now.

However, of_numa.c still uses these attributes.

$ rg numa-node-id | grep -v dts
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:    * "numa-node-id" property
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:   *  "numa-node-id".  Any other type of error indicates
drivers/of/of_numa.c:  pr_warn("Invalid \"numa-node-id\" property in node %pOFn\n",

$ rg numa-node-id | grep binding

Nothing

Thanks,
Han

> 
> Best regards,
> Krzysztof
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
