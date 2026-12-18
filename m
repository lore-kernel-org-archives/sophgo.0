Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618273;
	b=mORsnqpuPwMqxVsZObmlbHlB/m+i0Dy6bZePLbXn8nLzW/sucVAPZtNdv/fJZC0T+cjz
	 pN+Rer2kg2c0Cxt/53eaXvRMTZWkH+vKZQVltBT/Pr8KorAFwik2iMbQk1uMUVUabdJJP
	 ZJdNA40jCOs3RTysiXeZntFg7eb3IJMJ0SGwl2IzMFTzJnP8IujCAtuTIJMImLPTIHBcO
	 p2uEgbycxVQbbFRTMIa9trLeuD9UwWFPQ02lyEVfxCMvo1ppHqtTUg1ZMTLFCk5w9Zfeo
	 E9leOlqB3+kdhejmsXdnf93u17kO21p1kLxR8fgSdbYfGZ4wYq/7+JHguH1jFMH71UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
	b=rh9thhLVd6b/VsAqVWpIvSN0N0e+xszBGsWiLeDzy9VYohmNGdy7kvB9rJBaVyBzMsOj
	 QcUIy4Bw2JRUjV1hBaV5aZVxeQ9QWnGdq7PYR2DOH3y3xPCtkVszU9QZnNK4ljSQRrNm8
	 ToilgBjlOZlq8Wbkt2gHPF06/dXEaZoUC76eM2IKJj/5cgBRjjBFNQQ3jrjBqT2j0X0Sf
	 7dObpshpD0LLBKNMsaNC/4cHK/vjhsiRA/+G/omwU5iPdP510vusSaiOizCQ0hbcfMGzk
	 9WTuNyW+ORncGX9XhxR5Z+kazQIKgyc7q3LdAwiyTeVMTe0T/C5qgijCoIRe72WX0VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b="HmM2/mX7";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62FE606A68C
	for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 18:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62FE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=HmM2/mX7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so19000485e9.2
        for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 10:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618271; x=1798223071; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
        b=HmM2/mX7WmOJ+KIMggiflLShy4BrUCLzIHC8dHkwuO4XLiWCtPVHl9GmaqTFQOJLzf
         lLAZ63XgiqfJrkogimff7lzXsQUi75JJfyGtaNu3yCRh/ncTLkmMlJo1ntzPhdzgtVuL
         cru/c2lqdZoB5VWzHoawIgpGpn8Ft5022GdcQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618271; x=1798223071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
        b=UIIgwRr7GSsTHf1H6WPEopnqmOT+KQ+CFdX8FW9uGIxL+eEmHGliGpZl5OIdpF1iES
         ZIAb5jtvYHMfPiV+rBvuUuXFlKX7DG+RR/l62uMADQAdgCekKFNhm1vx2W8HT3FqZFpY
         44Swe6O91yWU+Qq/+9yorcA7eUkriuPT38vPhPbru2y3VkB2HAWyDvmggta7zWupph8v
         crRL7w9tefWDni0FhunpwqVJiWMf5JnZXl8a3USX2iJF+rveEkV2vU/awu3YEGsKYMIw
         qKpQ6eUGzMlnFDIFjqSvCcLVC4cz9oa+54KXpZNc9jgjGSySRRppPOiL2o1L6JryxugA
         CNGg==
X-Forwarded-Encrypted: i=1; AL+hErFYveIYbjGFyIyLJ1MYA5L/G26OhNvHGeVjZQDg55qC6r+v3338DvVQVXr0DrS/R/VCuT4prUg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEJFEAj/bDlc4gXt+JVDHuTsACwembkOLDI2hEeIIG5Ym55aspY
	V20SHNU3+kRquf4U85UafGiVMx06cdcBEZRSbqYSj9yD2c7AiG72uKUdR/CscMn9SYU=
X-Gm-Gg: AZFdTZdpB2/HBzdW7Yx7bsbAFbv25pVLdbhHLPZDJvFj0KaPdVthVtUQeaghcb6tN9j
	uY4sZXFZ+2yNMO9egay2v7rAR+jbtbnb/XM+wpV6o6X5z1pLOBCWkzzJ4vFoK1lcgH+e7l9126U
	egXXkN2CdVeLYAFi5dXWOSIXdvmKYBbvdpvnJug/u09DfYEW5b0ChziboiCURtsSTNU2c9BCUyD
	jHMJfj6wbcfjGhGu01tH64uCo6BBJ0UBmDk4w4J0drDTv/m6MT5qpeSVYNp98f27lkAOBiJlz7u
	8CFEempYI7kBZEa/IANdsssdxjYTyAiMJ1ekRS5h/FdQwZCZcQCYOniVzWfm0c3BDG3O1XWMnR0
	e6DIP/pC9VcHGWyCMzAcRPpTeLFNIdRHa2MTZ14nMvW25Z61j9hK08xycIkBSPwtN+sgK24YgP+
	sZxsW0vGkoemTEh853RYNngBk+T7ePMtWLrKZdblPxHbMSDO3QVaPCfkgZFE8r1q8gyKv797V8e
	TohFc9q81c6jIHssYIeRWmT33GqEU8OnDAAhipegtFrLr7Js8fEfb9EeaVddzDnJrF38UVyJ1St
	grl2XJzawtR3cypZxVRPYq76wLSZMWtUmDVoLLmUlCHhcd2cjk1wK1iHsrgiIADVApl3nLiT+WK
	ZnIwECPo1ceyD8tniQkJoXLWIDrAI3erhuYAZPMBE0wdPefTKoTyjWmVNkoE64PPavG/8UVfm4Z
	PutKlTxDnsZ7I4zatTwsOW1VubbApQPY7Lpp6X0yX1hxg=
X-Received: by 2002:a05:600c:8597:b0:4bd:8c7e:736d with SMTP id 5b1f17b1804b1-4bd9e0dbc18mr88414015e9.28.1797618271250;
        Fri, 18 Dec 2026 10:24:31 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:30 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 5/5] usb: dwc2: gadget: drain a disabled isoc OUT endpoint on ep_disable
Date: Fri, 18 Dec 2026 20:24:21 +0200
Message-ID: <20261218182422.49650-6-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261218182422.49650-1-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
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

A descriptor DMA isochronous OUT endpoint can be disabled by the core on
a BNA that the interrupt handler has not seen yet, for example when a
USB reset or a SET_INTERFACE on EP0 is handled first in the same
interrupt. The packets the core holds for it then stay at the head of
the shared Rx FIFO after the endpoint is gone: EP0 stalls, and a later
core reset times out waiting for the AHB master to go idle.

In dwc2_hsotg_ep_disable(), drain such an endpoint when it is active but
not enabled, as the BNA restart does, for up to 200 us. With nothing held
the drain costs one 25 us wait.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 3399931693f8..55125f7e7c3e 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2279,7 +2279,7 @@ static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep)
 #define DWC2_ISOC_OUT_DRAIN_IDLE_US	25
 /* The longest the core may take to write a packet it took a descriptor for. */
 #define DWC2_ISOC_OUT_DRAIN_WRITE_US	100
-/* The longest a drain runs from the interrupt handler. */
+/* The longest a drain runs. */
 #define DWC2_ISOC_OUT_DRAIN_US		200
 
 static u32 dwc2_gadget_desc_buff_sts(struct dwc2_dma_desc *desc)
@@ -4537,6 +4537,19 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 
 	ctrl = dwc2_readl(hsotg, epctrl_reg);
 
+	/*
+	 * A descriptor DMA isochronous OUT endpoint that the core disabled on
+	 * a BNA not handled yet still holds packets, which would stall EP0
+	 * after the endpoint is gone. Drop them. The core holds such a packet
+	 * for a descriptor, so an Rx FIFO flush would not release it.
+	 */
+	if (using_desc_dma(hsotg) && hs_ep->isochronous && !dir_in &&
+	    hs_ep->desc_list && hs_ep->isoc_out_drain &&
+	    (ctrl & (DXEPCTL_USBACTEP | DXEPCTL_EPENA)) == DXEPCTL_USBACTEP) {
+		dwc2_writel(hsotg, ctrl | DXEPCTL_SNAK, epctrl_reg);
+		dwc2_gadget_isoc_out_drain(hs_ep, DWC2_ISOC_OUT_DRAIN_US);
+	}
+
 	if (ctrl & DXEPCTL_EPENA)
 		dwc2_hsotg_ep_stop_xfr(hsotg, hs_ep);
 
-- 
2.56.1.windows.1

