Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421784;
	b=YNKw1OOgXnxSLvSwD/xM1+QsNa02yeN86w/Fw4m/eI2RpZFp4iHuHhpZPqkE1Ube5V84
	 2jsBxq0CIe8QlkmCDqxgc8dtf90Z2gTXtFgIHXJvjdgBo9QK/rY0eooHShhoUXIwBu1XP
	 8WNw/j/mXZ8C0aGBu3hzO6U+YPjZZvfdrOuHHDal4qNv4H4LfmstussiJCwD1oU/Y6bsa
	 edinWNA1JvBi4ZleqGjTPmhBndAcztI3m/3gNbn04hIbW9+zTbT1gpFm6wDaPOWQ1UmFM
	 Nn7CTL+h4OfSHGvXf1usWHVibXpPsbVM2do3p+WKTzyvD/7eZ6VC9r625GRTWal7xsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
	b=xkOnO9SIB1OPgJzpzQEqalklKzkn7oBUtqpz6WxZgDzU4h1xgeXzV5wpNttQnlYLyuuD
	 j5c2rp7FlGv8sbKc0mPZax6mJxd/IsmG8MKG1x8WrZkdEvmi9bnDJLmazFAmRXcKmX4TK
	 Zw9BQ6Q1PUDUA+JOIABxs3jaXaHG8yOqSSdfC8tFwZUB6A3nWj4MgZ6v1z77kPt1uLV+i
	 FxS+CBIr8talyYMBTLxMZnKoR57DVj3qTGeKN5sysSYDD61/oAstb2bj6qHA8QnSpv1Mx
	 it8OVX+0IGWFCgEFyNLWdb0Oc1ZG7vwHSS65X9kXq3w7aybBi6Nggo8Oj//FaLLi9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bSQ5/ye3";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03908606A31F
	for <sophgo@lists.linux.dev>; Mon, 28 Dec 2026 01:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03908606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bSQ5/ye3
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so2081346b3a.3
        for <sophgo@lists.linux.dev>; Sun, 27 Dec 2026 17:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421782; x=1799026582; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=bSQ5/ye3CYzoc6/AEHDnJ+csChu2uyc6F7rGPeb4Am5S5tTKFfJ6TXsRPRPYLevxto
         +srUhmVER5mn44moAfizEz5NyUeiqD0mMcl6Q9NsLzshXatbDWWjdxfeGgzXzPvy0dka
         ncCz4WmCf29eRJ+2apLCw4HgzTjZ2WSuc+xF4kCm5efnq+TKeib+sKi2Vhc8ecDqc0FH
         CkmiqLZbR2dm584haJiOLl4FifZgpNzeMjTzOxPL6Un5uTb16DoqEUwL5oAOiFnzaSNd
         By4Nf00IHn0chjPVbrpb2ArI5bSK6CEDSIIg5g9trEsf2OHkr3/mI5ZJvjUw22SIyjum
         i2+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421782; x=1799026582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=zYJjcA0kjo7FEqSrH6DpxvY5XkqkUDefg8OdlP/UG0msL0Vgx1Bz/ZrVBW4iLfQCnf
         FV3K8lEyo+bSInOj2IAUV6aM+MI63TaG2XH9UQzPRqZABWYX9Im2UjzhROox5fBKmNqH
         5+X41u5vmY/OSN8lvS26NY932ODew6t6Lv6W0LJt0Sih3MaVT0VoXZtxSucz5liAm4Qz
         Rdueq0Gro2pY/XtYVDKDindIXu7rZlur86V80VkGDw1SRTT7Q3Cp6SJaIorzGbbXqUTM
         PpadGKjVLG8GsoirKLgZCu8ypskdGJcvp4lq5URI0yHTS1gxzUfknwIILWce9Q3z6T/A
         +WtQ==
X-Forwarded-Encrypted: i=1; AL+hErGumumE5lWwuAq9WxU73o5hG0EoVJULav3b6P2AqIjQ2vUCguYzd3pHxJJwQOQ++A/1vRld3dw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGQ0+gY4nRHFFcpe7ivaCfI5FC995UB+MD7zDrupKzD3BePwehJ
	60OYttC5N8UjniHs1QpxWXpQEKwEOFobvT/CPnlm4pi7JcidsaTTOx7f
X-Gm-Gg: AZFdTZeKe87GrzqvyqZVSWaJg4NeQOUxNY27Zpu2jv/H/4CfFTWWaZI3qE9zipRQTwg
	kbBJFBnZmKDTETS4vvG98xWARgnxlUdfRe8Bteax9J9IIA226HsFIMbYP4mKO5wbct0ts2IAF1o
	n6k0MCKccRfzxeE8pDJ6KR8UAs39UdCgTlVdN1G28qxlxc9wNX/YUm3iryRDDVBbdIyFPJfI4LD
	ZM4KNfhV/fhWIupIUidOBvpbDnGafgoyfoKCFz8nftQ3gPVNf5mNocnVkSk27yv/e7AGpSkVIn7
	7IZjouUKscWQTgdj6M6l3bEqaReDZBEVcjV7VQNL8RcWnTHpglEUr2kac0xPwz8G387Irua17Nc
	haUt6rwF4Uw1Xnuu/4AQGNvFCwhYCok63cOgk4t9Aj1zsLLZPXNhazlA+WUtIu8IgVohQVgOy9U
	3h77PSrFVHyrEg334lIMzwBq9Sva/iEvmNw2hQw2R4BLHmJ1t/RGPneUHVtngu5fvYfc9JKhNPv
	7v4xhkTqvtFiAzWb49d774WhzvajEpfl1PpBFDThIFPCwSyMbGhaV9wNv2SNo1NgiBpOTZNG2Sn
	LR5rOrHsmuHfgm6wIzRV/b2l0ed19SGy/hMoghIgi+xb7Wbu
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr15159721b3a.52.1798421782301;
        Sun, 27 Dec 2026 17:36:22 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm18818315b3a.47.2026.12.27.17.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:36:21 -0800 (PST)
Date: Mon, 28 Dec 2026 09:35:49 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
Message-ID: <azG8XqWf0WR9D-B_@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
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
In-Reply-To: <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>

On Mon, Dec 28, 2026 at 09:24:58AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
> streams from the two CSI-2 MACs and writes RAW frames to memory.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++++++++++++++++++++
>  1 file changed, 101 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> new file mode 100644
> index 000000000000..bdafd7707c88
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> @@ -0,0 +1,101 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 Image Signal Processing Unit
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-isp
> +
> +  reg:
> +    maxItems: 1
> +

NAK on this binding and patch 5 too, the same reason for the requirement
to split the device into small, maintainable device. Submitting vendor
design directly is not accepted as it can be maintained across different
sophgo IPs.

Regards,
Inochi

> +  clocks:
> +    maxItems: 4
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: raw
> +      - const: top
> +      - const: cfg
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  resets:
> +    maxItems: 1
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 0.
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 1.
> +
> +    required:
> +      - port@0
> +      - port@1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    isp@a000000 {
> +        compatible = "sophgo,sg2000-isp";
> +        reg = <0x0a000000 0x80000>;
> +        clocks = <&clk CLK_SRC_VIP_SYS_0>,
> +                 <&clk CLK_RAW_VIP>,
> +                 <&clk CLK_ISP_TOP_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "raw", "top", "cfg";
> +        interrupts = <24 IRQ_TYPE_LEVEL_HIGH>;
> +        resets = <&rst 6>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out0>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 
