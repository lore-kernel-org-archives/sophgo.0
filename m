Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631886;
	b=gR1RatI8cNasLlwtgDRv8OUi30vAjOdAadfQt4eJH+dR+43kRvXlrCa+x4ai/ImrPPos
	 I/+KO+QDMk2BBiXq72VQVdLsx1viuQtRVePjQtPJyYMPnclB08lvZDRRkNkcssWXHDG4Q
	 qAUL/YIaN14RVPkxWLt+fJxM724v3To9qQJT9Dqc8LPf33SF0bgCCOdSWKvNV3aDTJGWC
	 5wIL0cSzp1hobP9uJT3Itkn1Ttx8YqmMGPv/3KtmrNUWIWcmvyQgt37tY9GHNXZux88Gm
	 vGSW0iHUByDWmBCHVYVolLOtWL5Is0CmRvh1VCfdexnaTvFX6oQi8ZutXEMcdQENzrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
	b=MQyG+HA5yQoMEtZubGgrvk7yIKFUzhTP0QU9mbOhw/IPjFqlm3pdvV5+Ggpn4BWojV5a
	 HjQQ8uL54pz8BkNf2HYHruetd+VQq7mlCDk6+B9mvmFz4FWxiyxAmqytnunMNKvO2Uks4
	 RFABpjjJ/ACGIsylhArxTkhg+qa62VWoTyVec99I/Q58ieB5j36dYLYmg65LPuPJ62Nd8
	 SjJZLASslV72vAxM/y5un435RjPokpvNhfsPuXf5SrC6quFSUGvM9tUVDPg4cKy0ZxUH2
	 ooebKV7/PTIW5GXa1/RjuZRjfI0ftmRM5qfeJeGsZwHxSs4HEqtObhTemkha18wCh/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCqaik0P;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621FF606A684
	for <sophgo@lists.linux.dev>; Wed, 30 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621FF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCqaik0P
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2382bf051so3694676b3a.3
        for <sophgo@lists.linux.dev>; Wed, 30 Dec 2026 03:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631885; x=1799236685; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
        b=hCqaik0P45+wvYufha7peXjbIyDXRRUw09ZT9NGPcnqKEmDsTKSeLNx5aSF023Q2Nm
         Ze7dH5bwC5bfIqCwPj6Lhx/ImzmSGMRDPOUiUHhHv7rRlFlLQNS1LgPaHces+WeFeO+N
         tlFqzNt6kXmNyqgrd++zXjT+cvy0YOsDVsZOldpAxvEhjIpgMuKjii139rGnuBSpztfB
         GyGN1jLNKSKr6nQre0f2hcex783yj6rXeO8x21ooybUmVRYq3fso9HASMobMbv1cxllj
         l47LME2LkqLa0Hvo++Wtl4V22gi3BonZhR74SNoP6H/L/VaRC70FKvaXmFogAr6zqWrm
         1brw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631885; x=1799236685;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
        b=qnjjQN+avRqOK3QgqVS7cN5cCIvj7mwxqCJ4qlntfISxLCcJs3kAIBWRkl//mxcT4u
         V1HmgdldSgevQt80kM3tHAffhu9YxWWee4Eq6WOcy8EPtSLlUdxbPq04nAIHBwdOjZnY
         FdYaB5dl3cwh055d/UjhNht15tz8zWlhld6TNss2KwY8cJzXF0BcSS5STNB6zFxO/27e
         sUq8RXNmJvjKjLQBTWO3Vw0Wk6QRWDVLMC9ERoCImdeJGsIMGkGLaSewu5p3HZLPNxCb
         kEs4hwN9BgYSjV8Zl+Rdzla0RafzP37Ubsw4QYzd206aFVFpGSF0Sw13ni55Ri8rHLZ1
         vtzA==
X-Forwarded-Encrypted: i=1; AL+hErFkQTYqJOQugO5ntjHamVtFSFM2kjJQmFSjtxWB9I7x4P0sBXZVPU+7QyLCChGcal6WFMRzd5s=@lists.linux.dev
X-Gm-Message-State: AB4q+uHdOjV2X4odTCBc3hMEaEL0KS6JH5POQ6ubCiisF+q5hb7nhfx8
	F2n5W/sX2yKCfFmAFz4nCZmweo+B9Cd/sNZaE7OgSVepcQ2xcckTjcv1
X-Gm-Gg: AZFdTZd5gq4x3qvJ5LcDkqM/Qq4Gjr9dPevTlzm/JE2TJrz816yZ3S0nkArTXfYVsbf
	oDHpoSaFfePKF7EzjgPxj7NOETbQ26RIxRLyXfQ+gaeRIKXUirebjMl75HNzca45DcPUAXC0oB/
	mDxRKL6mAdUmik56iDnXzVP9JR9CO6Xs5ydE4Su8r3VlWymxIyNOZT3ZBK2hvWr1+ZvwA1bnZ6i
	zVV/cHIwX2uaWWzVNZV0Epn3e4I3qKiIH93WlV7egPvkhuVSAj56S2naFpwcuoED5jDETplonME
	1xLzwV2Qi2ZAld6pEvXoa4u0eqfxp1dRCWe2Ic77Gh9O8DL2T5aDEjVZFkFH+8XFm3j5GS0XQ1f
	8kQhj3Eqy6rCOb4Lg0gi2LofLwTfcOl2MTWJ5bX0YiB/lqQd0ZZh7yqUOGvUmXwYtPv0iZUpWj/
	3CeQdoZ244702MkWxd0q8Hkril3Q2zX5Pvy+IBicuHTFyFiMnSGgMyq5LxrgNi1CDWs+uLGLNwi
	1xpH102BneW6wzc30S9FyLGM6EAjS3t5dhp3gfjIQvjqu318F+AWr6fQjOH1J/Q39Omyo3elnnS
	zZBj4OsGPGyK5xEWeQh+mN0WPREPWUPBIH6mneK4qj2oyX8K
X-Received: by 2002:a05:6a00:94f2:b0:8f2:2bc5:3ec9 with SMTP id d2e1a72fcca58-8f274c64f74mr21946645b3a.15.1798631884527;
        Wed, 30 Dec 2026 03:58:04 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm24789645b3a.8.2026.12.30.03.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:58:04 -0800 (PST)
Date: Wed, 30 Dec 2026 19:57:27 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Inochi Amaoto <inochiama@gmail.com>, 
	Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azTwk1M-XmHQinjb@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
 <azG7gB-h3DXsCGtY@inochi.infowork>
 <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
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
In-Reply-To: <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>

On Wed, Dec 30, 2026 at 07:47:43PM +0800, Shuwei Wu wrote:
> Hi Inochi,
> 
> On Mon Dec 28, 2026 at 9:32 AM CST, Inochi Amaoto wrote:
> > On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> >> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> >> receiver sharing a six-lane D-PHY.
> >> 
> >> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> >> ---
> >>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
> >>  1 file changed, 220 insertions(+)
> >> 
> >> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> new file mode 100644
> >> index 000000000000..ad99a71934d1
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> @@ -0,0 +1,220 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Sophgo SG2000 MIPI CSI-2 receiver
> >> +
> >> +maintainers:
> >> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> >> +
> >> +description:
> >> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> >> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> >> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    const: sophgo,sg2000-csi2
> >> +
> >> +  reg:
> >> +    maxItems: 3
> >> +
> >> +  reg-names:
> >> +    items:
> >> +      - const: mac0
> >> +      - const: mac1
> >> +      - const: dphy
> >
> >
> > NAK on this design.
> >
> > The mac and the the phy must be spilt into separated devices.
> >
> > IIRC the mac can be also seperated. Using the same device abstraction
> > of the vendor code is discouraged. This will make the binding and
> > the driver unmaintainable for newer devices.
> 
> Thanks for pointing this out.
> 
> I will seperate them in the next version.
> 

Before you do something further, I want to ensure whether you understand
the vendor codew fully? or just rewrite them with LLM? 

Even for me, I  can hardly understand the vendor code because of limited
documents. If you just do the rewrite with LLM without any document.
Please stop doing this and try to submit the thing you can ensure. 

My LLM scan told me that there are multiple behavior can not be ensured,
especially in the CSI device. So I am very curious about how do you
write this driver.

Regards,
Inochi

> >
> > Regards,
> > Inochi
> >
> >> +
> >> +  clocks:
> >> +    maxItems: 7
> >> +
> >> +  clock-names:
> >> +    items:
> >> +      - const: sys
> >> +      - const: be
> >> +      - const: mac0
> >> +      - const: mac1
> >> +      - const: rx0
> >> +      - const: rx1
> >> +      - const: cfg
> >> +
> >> +  resets:
> >> +    maxItems: 2
> >> +
> >> +  reset-names:
> >> +    items:
> >> +      - const: vip
> >> +      - const: cam0
> >> +
> >> +  sophgo,vip-syscon:
> >> +    $ref: /schemas/types.yaml#/definitions/phandle
> >> +    description:
> >> +      VIP system controller providing the per-MAC reset controls.
> >> +
> >> +  ports:
> >> +    $ref: /schemas/graph.yaml#/properties/ports
> >> +
> >> +    properties:
> >> +      port@0:
> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> +        unevaluatedProperties: false
> >> +        description: MIPI CSI-2 input port for MAC 0.
> >> +
> >> +        properties:
> >> +          endpoint:
> >> +            $ref: video-interfaces.yaml#
> >> +            unevaluatedProperties: false
> >> +
> >> +            properties:
> >> +              bus-type:
> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> +
> >> +              clock-lanes:
> >> +                maximum: 5
> >> +
> >> +              data-lanes:
> >> +                oneOf:
> >> +                  - minItems: 1
> >> +                    maxItems: 2
> >> +                  - minItems: 4
> >> +                    maxItems: 4
> >> +                items:
> >> +                  maximum: 5
> >> +
> >> +              lane-polarities:
> >> +                oneOf:
> >> +                  - minItems: 2
> >> +                    maxItems: 3
> >> +                  - minItems: 5
> >> +                    maxItems: 5
> >> +
> >> +            required:
> >> +              - clock-lanes
> >> +              - data-lanes
> >> +
> >> +      port@1:
> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> +        unevaluatedProperties: false
> >> +        description: MIPI CSI-2 input port for MAC 1.
> >> +
> >> +        properties:
> >> +          endpoint:
> >> +            $ref: video-interfaces.yaml#
> >> +            unevaluatedProperties: false
> >> +
> >> +            properties:
> >> +              bus-type:
> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> +
> >> +              clock-lanes:
> >> +                minimum: 3
> >> +                maximum: 5
> >> +
> >> +              data-lanes:
> >> +                minItems: 1
> >> +                maxItems: 2
> >> +                items:
> >> +                  minimum: 3
> >> +                  maximum: 5
> >> +
> >> +              lane-polarities:
> >> +                minItems: 2
> >> +                maxItems: 3
> >> +
> >> +            required:
> >> +              - clock-lanes
> >> +              - data-lanes
> >> +
> >> +      port@2:
> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> +        description: Video output from MAC 0 to ISP.
> >> +
> >> +      port@3:
> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> +        description: Video output from MAC 1 to ISP.
> >> +
> >> +    required:
> >> +      - port@2
> >> +      - port@3
> >> +
> >> +required:
> >> +  - compatible
> >> +  - reg
> >> +  - reg-names
> >> +  - clocks
> >> +  - clock-names
> >> +  - resets
> >> +  - reset-names
> >> +  - sophgo,vip-syscon
> >> +  - ports
> >> +
> >> +additionalProperties: false
> >> +
> >> +examples:
> >> +  - |
> >> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> >> +    #include <dt-bindings/media/video-interfaces.h>
> >> +
> >> +    csi@a0c2000 {
> >> +        compatible = "sophgo,sg2000-csi2";
> >> +        reg = <0x0a0c2000 0x1000>,
> >> +              <0x0a0c4000 0x1000>,
> >> +              <0x0a0d0000 0x1000>;
> >> +        reg-names = "mac0", "mac1", "dphy";
> >> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> >> +                 <&clk CLK_CSI_BE_VIP>,
> >> +                 <&clk CLK_CSI_MAC0_VIP>,
> >> +                 <&clk CLK_CSI_MAC1_VIP>,
> >> +                 <&clk CLK_CSI0_RX_VIP>,
> >> +                 <&clk CLK_CSI1_RX_VIP>,
> >> +                 <&clk CLK_CFG_REG_VIP>;
> >> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> >> +        resets = <&rst 6>, <&rst 99>;
> >> +        reset-names = "vip", "cam0";
> >> +        sophgo,vip-syscon = <&vip_sys>;
> >> +
> >> +        ports {
> >> +            #address-cells = <1>;
> >> +            #size-cells = <0>;
> >> +
> >> +            port@0 {
> >> +                reg = <0>;
> >> +
> >> +                endpoint {
> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> +                    clock-lanes = <2>;
> >> +                    data-lanes = <0 1>;
> >> +                    remote-endpoint = <&sensor0_out>;
> >> +                };
> >> +            };
> >> +
> >> +            port@1 {
> >> +                reg = <1>;
> >> +
> >> +                endpoint {
> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> +                    clock-lanes = <5>;
> >> +                    data-lanes = <3 4>;
> >> +                    remote-endpoint = <&sensor1_out>;
> >> +                };
> >> +            };
> >> +
> >> +            port@2 {
> >> +                reg = <2>;
> >> +
> >> +                endpoint {
> >> +                    remote-endpoint = <&isp_in0>;
> >> +                };
> >> +            };
> >> +
> >> +            port@3 {
> >> +                reg = <3>;
> >> +
> >> +                endpoint {
> >> +                    remote-endpoint = <&isp_in1>;
> >> +                };
> >> +            };
> >> +        };
> >> +    };
> >> 
> >> -- 
> >> 2.55.0
> >> 
> 
> -- 
> Best regards,
> Shuwei Wu
