Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135371;
	b=SqqMYJ9HOdjVgIPjhzf34lU3RWWazbIGmaprR47cSRvM3qHiYggh2PUCOInlVtt1Uj23
	 JV/wB6wW0mpE4MkauyWFAZJVfobq4w0N47GDIVamp8HaPbvqeC/oot5cKlgllA9CjIday
	 5q0y6EszqvmpG0POcFGTqfLT+rCUqLuxWtHob6kOSLXSHGNNInqJUn5AIuW05Dc3bGpEC
	 nGLkAbHxe/AApVfcrnXaWDbLMNBB8GuWvHOdG4360b/Ktf2ps8xgtb3a+Xgk7hwCvA11l
	 QUKdHyqnuZQGJVjs/kwihccjIzO6zFOoWQtuEp1S0qklh/00K6T5EWjfo9AL5pQdSBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KSDzNXQJDvMsf3ZxApgMa5zEmdOOw7OrqN0TzdnVSFg=;
	b=nj3giil9i5p1i8Q8C/+K1FZWmZI/NiW9xjwVfhTktag54Bos4Hg9kstRkaIEqoWceWue
	 IfwMDAVHVs2EdbWw4TSc4tYm9bFFiDvZ3j0u/WSgHOMf2AHd0UjWmmnErbEeS/4vakX6m
	 mVxzY1Jk8GCAD9KWmn3urZ3HPslTIcUL905MhROBuBCCC0dXZ+MzP0PgF/wo47c2jxpRK
	 RDlf0E7CflcHRQMsIR4t6WEvVTyywhhMbt8M7QLfXnFjfcgkVqlWckEnAP89puhkw2esA
	 D1/l8rB388LpCDAXIurTCSqfWdwAZcEIGTPXFTnRIoOfKBUqSk8C6Nzfrh7KQfCHW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=HjUKo9Ie;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9124E606A322
	for <sophgo@lists.linux.dev>; Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9124E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=HjUKo9Ie
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so151027305e9.1
        for <sophgo@lists.linux.dev>; Tue, 01 Dec 2026 06:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796135367; x=1796740167; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSDzNXQJDvMsf3ZxApgMa5zEmdOOw7OrqN0TzdnVSFg=;
        b=HjUKo9IefrpAxWekD6TO057ZIWzN++Mfe/2bE438LogKr3e86MmJwrDn0wsJU7hbIK
         zdsWfsLbYwIBA8/RewvhzappsuED4x0ah1iWz0h8A3rMgWoMXBjvuC4HbPaMs56xn4Mb
         UCMTzjEY10lXQMSWLQxlnRJM6Ca3yBOYPsvNc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135367; x=1796740167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSDzNXQJDvMsf3ZxApgMa5zEmdOOw7OrqN0TzdnVSFg=;
        b=Uyle7VQrYs7ICvxFY8kMocaDCjJs5O8jQzMFLatfhB8V8R7pI3HFulO7MiPhVJ3wBB
         aefwNkUY8HkF0sE3WWQfS1psKVrbWly05SP4YnXpUIpf2vOU1t1quVrd7PLgSAJpK/sD
         EnNF+Div7QhO9BOOSfJTW/F3/a9XFIJJz9WKAIy3c+L7qTRh4oDfUSQviOqZ0efVt8Cr
         G4HZH8v8SXRPRqD9u4lVqpBWCo+dE4ndpnIemmjm0iF4MOfIpIRzbfeXMyf5dSHi1jm6
         jAoearo3zqQ0ODkj7ZxGdOFN4dBpv/gCWX8VfSzrOkhtfzOlO/4muydYBEnlCLEsiH6B
         BVTA==
X-Forwarded-Encrypted: i=1; AL+hErEMBcsi9YjY8+ocFlgmhGYuRYmqHq/8ZmKJWawExmUFzSI0lwJJEhoRWjykv3TskRdSFYKBN1Q=@lists.linux.dev
X-Gm-Message-State: APuU4Z//0TSNGoumW4rWcxhyycT6tX7/ZvwaaudCIcGQfa2sTAr/YEtw
	coDDdc4P8c1WfKnuv/9mL2INedyL0f0flu6I353Ocb9TTTKg9fhyZXARHh++3/Es8xU=
X-Gm-Gg: AZFdTZfThrHXesOkFM9/6atHrSX3PUjW6k1KXAwV/OJm2cnkWwyOl+PKifwOnkejgqk
	QlTTRVObQy0g93UFhDYgqSrvbjbgBTDrInS0m+milFcnu3joLi7CYAawUIOETZ+Wu2gDesXU6Hi
	mN4bdh9uxqqRAAm+U7i9KZdRwadMCWNIkQ1WDapGmhZrP3lWnPkHm2gfSUI5kL1rtXSozTX7G1l
	gqIn5gpAXWutLo8y+Kp69EJpepwhimjrlW7KnzOGi5Ni1tLVszGWt5gXpGfFqm1CFfwMPmQu0oe
	W/3Il+yYnHcse92cav+v4XtS1bsPTB9pZ6qvwzT+B6bzHs1rzobGw8PsjoYOUxw6yVOpND887Rp
	9rmH7MmLx9g4jgIJuCjHScVwl6w6p8dw3wuY5q/o0PcPO1JiKYnmoSAbobCo1MVTyMBqWjQhsdc
	qNpj/bZha82gPFSXfdm+dZwJ+JdlXPEb2AxuS8+JRy3Ls90CwjHoaJhbbQAnG9QQ3b4fvGvGj4q
	yL4l3a1cnjAoZPr5/Kot0NTNT4rwy3dVScQ3ep7gRmYYg/bzfX9nYDBtqa8AyqU4ysTsvHL5SBG
	kN6Ds9SYBxxYfakYQ22UkVypvasIScO//WBOjqFZYR+Atsimfy+lGMoVbgpPz1xKBsQz4Fga6XE
	iuZLvg1aiXxfPgrnyC2ORDN4usRYrUneUheulvgfgngInbFojdX5o4P6G0XvKxAXCFAB7tUUrf7
	rIILC7mXkQRVURNLgOoiBpbUxVpcOqZKM4oJDLhQ58AeM=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr751431735e9.3.1796135366909;
        Tue, 01 Dec 2026 06:29:26 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1011034555e9.10.2026.12.01.06.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:29:26 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v3 2/3] usb: dwc2: gadget: restart descriptor DMA bulk and interrupt endpoints after BNA
Date: Tue,  1 Dec 2026 16:29:18 +0200
Message-ID: <20261201142920.49830-3-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261201142920.49830-1-vadim@yuzi.co>
References: <20261201142920.49830-1-vadim@yuzi.co>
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

In descriptor DMA mode the core raises BNA and disables an endpoint when
the descriptor it fetches is not marked host ready. For isochronous
endpoints dwc2 handles that; for bulk and interrupt endpoints it only
logs the interrupt at debug level. Nothing was transferred and no
XferCompl follows, so the request stays current, the requests queued
behind it never start, and the function driver waits for a completion
that never comes.

On a Sophgo SG2002 (DWC_otg 4.20a) with a video pipeline loading the
DRAM this happened every minute or two to the bulk IN endpoint of
f_mass_storage: debugfs showed the endpoint disabled with an 18-byte
REQUEST SENSE reply current and nothing done, the 13-byte CSW queued
behind it, and f_mass_storage asleep waiting for its buffer. The host's
command timed out after 30 s and it reset the port. Read in the BNA
handler, the descriptor is 0x0e000012: host ready, last, short,
interrupt on completion, 18 bytes. The chain is written completely
before the endpoint is enabled, so the core fetched the descriptor
before the CPU's stores to it reached memory. The next patch closes
that window on this SoC, but a BNA on such an endpoint should not leave
it dead on any platform.

When a bulk or interrupt endpoint other than EP0 raises BNA, is disabled
and not halted, start its current request again, which fills the
descriptor anew. Start it from what has been transferred of it, the way
the next part of a request longer than one chain is started, so that a
BNA on a later part does not send or fill the start of the buffer
again. Report the BNA with a rate limited warning instead of
at debug level: unlike on an isochronous endpoint it is not expected.

Do this only while the first descriptor of the chain still reads host
ready. If the core has taken it, a part of the chain has been
transferred that req.actual does not include yet, and starting again
would transfer that part twice. Such a BNA is only reported.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 55 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 8ca0667b4c85..3f3de2fd4590 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2502,6 +2502,52 @@ static void dwc2_gadget_handle_isoc_bna(struct dwc2_hsotg_ep *hs_ep)
 		dwc2_gadget_restart_isoc_out_ddma(hs_ep);
 }
 
+/*
+ * dwc2_gadget_handle_nonisoc_bna - handle BNA interrupt for bulk and
+ * interrupt endpoints in descriptor DMA mode.
+ * @hs_ep: The endpoint, not EP0 and not isochronous.
+ * @ints: The endpoint interrupts that came with the BNA, for the log.
+ *
+ * The core raises BNA and disables the endpoint when the descriptor it
+ * fetches is not marked host ready. The chain of a bulk or interrupt
+ * endpoint is complete before the endpoint is enabled, and afterwards the
+ * descriptor reads host ready, so the core read it before the CPU's writes
+ * to it reached memory. Nothing was transferred and no XferCompl
+ * follows: the request stays current, the ones queued behind it never
+ * start, and the function waits until the host gives up and resets the
+ * port. Start the request again from what has been transferred of it, as
+ * for the next part of a request longer than one chain; that fills the
+ * descriptor anew.
+ *
+ * This is done only while the first descriptor of the chain is still host
+ * ready. If the core has taken it, a part of the chain has been transferred
+ * that the request does not account for yet, and starting again would
+ * transfer that part twice.
+ */
+static void dwc2_gadget_handle_nonisoc_bna(struct dwc2_hsotg_ep *hs_ep,
+					   u32 ints)
+{
+	struct dwc2_hsotg *hsotg = hs_ep->parent;
+	struct dwc2_hsotg_req *hs_req = hs_ep->req;
+	u32 epctl_reg = hs_ep->dir_in ? DIEPCTL(hs_ep->index) :
+					DOEPCTL(hs_ep->index);
+	u32 epctl = dwc2_readl(hsotg, epctl_reg);
+	u32 status = hs_ep->desc_list ? READ_ONCE(hs_ep->desc_list[0].status) : 0;
+	bool restart = hs_req && !hs_ep->halted && hs_ep->desc_list &&
+		       !(epctl & (DXEPCTL_EPENA | DXEPCTL_STALL)) &&
+		       status >> DEV_DMA_BUFF_STS_SHIFT == DEV_DMA_BUFF_STS_HREADY;
+
+	dev_warn_ratelimited(hsotg->dev,
+			     "%s: BNA, DxEPINT %08x DxEPCTL %08x descriptor %08x, %s\n",
+			     hs_ep->name, ints, epctl, status,
+			     restart ? "request restarted" : "not restarted");
+
+	if (!restart)
+		return;
+
+	dwc2_hsotg_start_req(hsotg, hs_ep, hs_req, true);
+}
+
 /**
  * dwc2_hsotg_rx_data - receive data from the FIFO for an endpoint
  * @hsotg: The device state.
@@ -3472,6 +3518,15 @@ static void dwc2_hsotg_epint(struct dwc2_hsotg *hsotg, unsigned int idx,
 	if (ints & DXEPINT_BACK2BACKSETUP)
 		dev_dbg(hsotg->dev, "%s: B2BSetup/INEPNakEff\n", __func__);
 
+	/*
+	 * A bulk or interrupt endpoint is restarted here, after the
+	 * endpoint-disabled handler above has flushed the TxFIFO of an IN
+	 * endpoint.
+	 */
+	if ((ints & DXEPINT_BNAINTR) && !hs_ep->isochronous &&
+	    using_desc_dma(hsotg) && idx)
+		dwc2_gadget_handle_nonisoc_bna(hs_ep, ints);
+
 	if (dir_in && !hs_ep->isochronous) {
 		/* not sure if this is important, but we'll clear it anyway */
 		if (ints & DXEPINT_INTKNTXFEMP) {
-- 
2.56.1.windows.1

