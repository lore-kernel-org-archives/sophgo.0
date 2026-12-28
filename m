Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421595;
	b=eK85ALSPMxDOA5yt4yYr/yvRMvXe814gf3PJhkZZa0pQ2YwjAdw0YjOK2Cuu55rxtlWe
	 k5gagRQotQg1aw3DAXs5R0yqaoQBgCuOkA3eBXcp0ifMO9tzP71hf3t+mNdrkI7luSM/t
	 OAyMDGa5vOiMkWxF0d33qOy89+p4Gv9WPvG8R14wacDB6U1fL+24QYx/PGqDWJWdrVLGL
	 NltjWaM78S3lQB0i4S5hgOPMyTdtaQhoXk37KOyUyMo8N8AN8VXzGX3+eQ/sGPqsinMyH
	 3Svvy187tJXSA2i8xoQvNVF/c2LwO0lC1wK51QUVLckBAFPk0fNB+W/LeIFy7UehZlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
	b=ga996x/rP+3aCMahRECu+aJSto3bmjbzmjIwIxQG8V9mxEZyOFZmBhfCojQHtllNm0so
	 0AVg0Sr+9v4e0GT2oGAhj2paJv1jiopVzu4a8rO5kecarlCvIF9TNNt6DXPEjU6hwnyHh
	 vBooz98hNEQTw8gxhalR1D95nzn4Jt1yfS6jwgsSVJeU81ptnFqUD5tjvmkOcCQ/HE8jJ
	 JuMN+1oI4ye4ddve2jaC99JvGjiJPMFuRKAJFMuKp/YmVtTHhM5FoNc0Y9IQ2dTCH8up/
	 lVG3d+IVP8wySB5VmKRmrG5vtuVtbRGoSiV/2xJbKfBgtbNuUy5EUCcju4GiEZrkNzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5Pxyjc1;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D26606A32D
	for <sophgo@lists.linux.dev>; Mon, 28 Dec 2026 01:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5Pxyjc1
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so1623878a91.1
        for <sophgo@lists.linux.dev>; Sun, 27 Dec 2026 17:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421594; x=1799026394; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
        b=q5Pxyjc17YdS5eYlUYKjS9zaKRKhyWOL6+R+jbLRUwCv3Ag0QuWFDgYatIuOMJRnp9
         SHX4ILZP/eIcgaYGLwYVcqHcj1X4k2WYxrt6Ec8Ghb3BPX0DpdDsigLMqYq5ukPVQu7w
         9rVXJq43zDxLNpA9+snH9SYmBd05hHn+iwujLjC/NZ0RR9L7u2fAuiy4oLpGW5wHAtgJ
         MG2gUPpPQwMRL9tZMQ9uMlELfAmv15576CxlhkV8JwU68LXOzmTXimh1tB9NHS4EN7WH
         5k2IlefBApfyH3E/E0SMmUhu0dK2Fq7s7nzq/s75aivUaY+SJj3rr31qNfEYLr0Go7aQ
         RhfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421594; x=1799026394;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
        b=UuggO8PFm+w73Ga1cSlhsjSpxulG8PYJ+Gpgj2fS7gktB5GDyv31vGbbzFeNR49F4Z
         aVuIZ0+paJQ5+doV6qNcF1f6+qdoollekMrBIYfZmfXBIuvNyHChqG4lHjv6EHhr4GEV
         L998VzZfl4ykBmwtQZdTpN5gGONrHeO4vXmacXmPuxsvSjIy8RNnSkbPU7p1Wj3VV84e
         pRTHR76J/u5Q+ecl6jiTXnFly2bsE1zrh9lDUIuP2Mm99rGsOfq9gdZvo1rAfr6fzk3G
         kw+XELAqHSqz3qMc/NI1GA2yyS/rMPBZG5lF5G1EjBhII2rRMZujCc2FnLLl31uKRopJ
         8Xfw==
X-Forwarded-Encrypted: i=1; AL+hErGdzbJprnhPzn819J9ytiMwMyuQmSof3JKepFGsdAQ5YCBcJQIZSp88PnTEq6cAWCF/pQZGe2c=@lists.linux.dev
X-Gm-Message-State: AB4q+uHj1k14Y4xzH9s49jqO04EZceWTGKkyXBhV0NAz+EE+U9sFfsE0
	NBujSrxDoa4fN3Y2Ojz0/m2tgmpCkrKWK6am20GncYVfX5y9gwzMiHNp
X-Gm-Gg: AZFdTZeMk7Btcms9+ls29OFHclcc32lqdXYZZK+73p5NwRGwduIU8zvXAceKt44QTla
	1moPdk3mVk/Egc9gSBH/4SfUL1Bq7X86L5nbSDg7IN1lawIm9tdo5oIkNXIbWAaVk8w9ta0RGbM
	6dTn0u6d8rXdK1VQmMHUJCJtJMZnB2X/XEa+AdF9tmJN2yJT3XuJ63fiUHOlLx6fcVXPWFukDFj
	8EGbPMBLLEYqgCOLm/mTNNnHn9MII5pdZJI0DJwGLY80/Liu77g26CovAYx0/vP9a63LeB0lbe7
	buYXnW2b31HCbU29qFlV/yXpALH+vdLGS2ycPETN4VeDb3fLp3QoMCMUR8hjcBIa51kBXNqpKHE
	itqDTIoUSjZUSidUsY6RO/TVMNF13JFT5EAs5FwEHRJ4IKiICoNYStebapju28mgYR2cOx7rlyS
	otmxDoTfbIR9ZEH28A6Olw+5orbXw22dOoOHlM4Zn9RBNKKngVP26On9MeJ9xiFrtxEEEgWmJ5Z
	LoCb4BLjGW5Y5QUD1rQcyZjjSu4heFYpgKu3DvXor+MFjBI+i10tRUtBcjp7NfoIY7VZuoxdDaM
	W3DXk+hYjqFJbFfKm7mPm1tMo3S3L022w/zlvf21xMnut/4Jfg==
X-Received: by 2002:a17:90b:288c:b0:3bc:453d:e2f5 with SMTP id 98e67ed59e1d1-3bc453de474mr5125090a91.30.1798421593745;
        Sun, 27 Dec 2026 17:33:13 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm37917200a91.15.2026.12.27.17.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:33:13 -0800 (PST)
Date: Mon, 28 Dec 2026 09:32:40 +0800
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
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azG7gB-h3DXsCGtY@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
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
In-Reply-To: <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>

On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> receiver sharing a six-lane D-PHY.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
>  1 file changed, 220 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> new file mode 100644
> index 000000000000..ad99a71934d1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> @@ -0,0 +1,220 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 MIPI CSI-2 receiver
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-csi2
> +
> +  reg:
> +    maxItems: 3
> +
> +  reg-names:
> +    items:
> +      - const: mac0
> +      - const: mac1
> +      - const: dphy


NAK on this design.

The mac and the the phy must be spilt into separated devices.

IIRC the mac can be also seperated. Using the same device abstraction
of the vendor code is discouraged. This will make the binding and
the driver unmaintainable for newer devices.

Regards,
Inochi

> +
> +  clocks:
> +    maxItems: 7
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: be
> +      - const: mac0
> +      - const: mac1
> +      - const: rx0
> +      - const: rx1
> +      - const: cfg
> +
> +  resets:
> +    maxItems: 2
> +
> +  reset-names:
> +    items:
> +      - const: vip
> +      - const: cam0
> +
> +  sophgo,vip-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      VIP system controller providing the per-MAC reset controls.
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: MIPI CSI-2 input port for MAC 0.
> +
> +        properties:
> +          endpoint:
> +            $ref: video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              bus-type:
> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> +
> +              clock-lanes:
> +                maximum: 5
> +
> +              data-lanes:
> +                oneOf:
> +                  - minItems: 1
> +                    maxItems: 2
> +                  - minItems: 4
> +                    maxItems: 4
> +                items:
> +                  maximum: 5
> +
> +              lane-polarities:
> +                oneOf:
> +                  - minItems: 2
> +                    maxItems: 3
> +                  - minItems: 5
> +                    maxItems: 5
> +
> +            required:
> +              - clock-lanes
> +              - data-lanes
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: MIPI CSI-2 input port for MAC 1.
> +
> +        properties:
> +          endpoint:
> +            $ref: video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              bus-type:
> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> +
> +              clock-lanes:
> +                minimum: 3
> +                maximum: 5
> +
> +              data-lanes:
> +                minItems: 1
> +                maxItems: 2
> +                items:
> +                  minimum: 3
> +                  maximum: 5
> +
> +              lane-polarities:
> +                minItems: 2
> +                maxItems: 3
> +
> +            required:
> +              - clock-lanes
> +              - data-lanes
> +
> +      port@2:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video output from MAC 0 to ISP.
> +
> +      port@3:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video output from MAC 1 to ISP.
> +
> +    required:
> +      - port@2
> +      - port@3
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - clock-names
> +  - resets
> +  - reset-names
> +  - sophgo,vip-syscon
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/media/video-interfaces.h>
> +
> +    csi@a0c2000 {
> +        compatible = "sophgo,sg2000-csi2";
> +        reg = <0x0a0c2000 0x1000>,
> +              <0x0a0c4000 0x1000>,
> +              <0x0a0d0000 0x1000>;
> +        reg-names = "mac0", "mac1", "dphy";
> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> +                 <&clk CLK_CSI_BE_VIP>,
> +                 <&clk CLK_CSI_MAC0_VIP>,
> +                 <&clk CLK_CSI_MAC1_VIP>,
> +                 <&clk CLK_CSI0_RX_VIP>,
> +                 <&clk CLK_CSI1_RX_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> +        resets = <&rst 6>, <&rst 99>;
> +        reset-names = "vip", "cam0";
> +        sophgo,vip-syscon = <&vip_sys>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +                    clock-lanes = <2>;
> +                    data-lanes = <0 1>;
> +                    remote-endpoint = <&sensor0_out>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +                    clock-lanes = <5>;
> +                    data-lanes = <3 4>;
> +                    remote-endpoint = <&sensor1_out>;
> +                };
> +            };
> +
> +            port@2 {
> +                reg = <2>;
> +
> +                endpoint {
> +                    remote-endpoint = <&isp_in0>;
> +                };
> +            };
> +
> +            port@3 {
> +                reg = <3>;
> +
> +                endpoint {
> +                    remote-endpoint = <&isp_in1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 
