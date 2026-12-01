Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135370;
	b=09nWej7blPl2BQ8vhUq1wHHx3s13qxkdLnfYj2ozQ7NegIanlBZ/uzIDJXE5EEpIN55L
	 sDjISF6pQTQw4tYdBSXPTxOtxUlkJK4Jwo/747zL6d+2qL6iMFNsdr4431njSzeRlJiA/
	 005Uc+vdslN5kN1Rov+PR5t1S2AhJSl8KQE5o3OXLrUOe+qnEPk74/qX5FdNtEi2N1cIE
	 IxuuGaqyBRljy209gWHL+x60ge1A4YMXpc5fMl8dUkkCjbjoe/lNXOCiqmsaLokUSPtpt
	 KjxWFfiHtT38umO3CdJieUt7VSbtv3kIyXXLROEs5EBHvEAy1g/ejQO/+5yQ727HNZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7beQ7YrM0zBbNBHxKiQJDh3uEUxe4xAS+n88t6Uq4ao=;
	b=v/UDmJbZPiucc8RZoXf+0k0Fzev96rAImnW283dJXkELI/wU8A+KS4Ghr+v1FsiaA6GA
	 FJqOa48VdA/cWtXcW7fRnkIZFV0RgKzohlC/nyRUPGil42g79TxgYSFUOLollwrRXl73/
	 7R4UqyZFVnkvPd1L6TtN64Z/LblzcMjXlg77Zev35CcdK0Y5fqls4CWQm97IG2jvERsRc
	 mjfRrOA7GNpQRt8eBKOMmNR0xuBaA4yHGGv+oCNaX6kpbP/pzuBuLSHe1RfFR8NjaZEGd
	 zGvNHEYX4MjfE0/7BU6ExtXx15LPSoYneOqjt9E5PUfz+f/VHANSBGIr94bomQXYk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=MuCwcjdO;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CE6606A687
	for <sophgo@lists.linux.dev>; Tue,  1 Dec 2026 14:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CE6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=MuCwcjdO
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so92374405e9.2
        for <sophgo@lists.linux.dev>; Tue, 01 Dec 2026 06:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796135368; x=1796740168; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7beQ7YrM0zBbNBHxKiQJDh3uEUxe4xAS+n88t6Uq4ao=;
        b=MuCwcjdO8fU7OSR2i+gNwkkf8I/igxkV1MnM8YZ5qPbmh0ViY23bIFUGBxx5YT8/l8
         DIDKrpid3XAjzjUttlpeOE9gsZFB9gs8U243U+AS1O3CaeWa1e3v55gNYeqZwMdA5/0Z
         WwIk3dsN9gE7glPTUn4nWLnKd50zBjoR10unA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135368; x=1796740168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7beQ7YrM0zBbNBHxKiQJDh3uEUxe4xAS+n88t6Uq4ao=;
        b=c6Qizs6gUyzyr+oUrVrbQ1quEP9VvFXowZfBMQ4ueBvWXrv00wo/srgBffJOM3XHK2
         6Ct3u9OYCPsLKoPnmC0OGoGlBGtHhvoPNUTEx0nsNQCkLfovtczzub5zW4SDIJFblEAe
         rJ/O0I5SU3qVSw4k83NaHmqEaFERjS2+E7xhWYMfFk6GZerLIUT2na+uhI9v9zNEFcOb
         HZONIRPBBIfYbn48zET+ydUHmjcS+5orlHGZlRsZ/v2TpDVEGqhsMWMrI67zZ4l6KNvK
         ENzhTArTo+iSLAHpe70/2EGsFbelxm0ucUEirt0KVXa0W3sHfnUmMAR4P3/u2MiAHtmc
         mr9g==
X-Forwarded-Encrypted: i=1; AL+hErGazhRFdwb2YT71sWcxv8dGc2EFwvZndg7t9ZFQsf2N6c+aeBLcRVUAk7o6QfzO9lvvQ+SgL4s=@lists.linux.dev
X-Gm-Message-State: APuU4Z8S7LxoPCrvH3jnEkWHJqBDpPIm4ktf/TyylmMOBMEqmzsS8J1h
	XFd1tCauWPNuaCTa4s/X3D6LLQzViAYr/a7aP0YQOkJMVh+wCSMCCuse5gdXffR0uyc=
X-Gm-Gg: AZFdTZe4DeUryCvXwKMy3SHqCSpVyywx/UEwXceMUpT7KQHshClTMhkGdvTTHR3h0xs
	ov7bPvScaNTG2RhGbVt1LKC7UVZfl0tVYPAhNlG2T1CdAbTkjfvaopucLSWHXIJy99kiwoH0pIw
	4tJMy+QPLLQuXakoS+nvHbLYk4oAf8nLKbZY95mFhpIBj7X374oN5jHvQTlFOhboCRQ7hInAu99
	Yv5+G2RQ8YAk30Rgtb0DhmIw3rKb5c5WA1YFFNvng16yTVNe+VhkwSB8behYtuk3VI6bm4vfRh+
	ggXT8SxPZfpx2E3sCShOaBHWr7yKp2pDH90SnCAqfb5JWhOz2N8b+0eXeUVUGpjKu8XeC59wYzH
	tXN31zAX/MvuK0iA7avpbJcbcpwUoNFI4hoA4G9gyEYEZ7DRS/AxKZbwwbxXxILYwv8SVuog9Wk
	n9t1Iq62BZxInlmq3Yvp23JIiSpn8U799OHpPxQYEhDzKsqxGYxG8JC8t3DPAnFRIM8EWxLwWCJ
	LTvZwm4ceevPM0Vp38WQCju3j8I8QN7S2BD9sPu6fSzCJ1bfo5KnRtTL3PwJ9Lgu6g+BtWTRTU6
	+p17ezvj9S5Y4V/+Alk0eq+aPB3qBASeIkQZjOKeswcbG7++21cOHJlnw8B2Lp12Z+o7TUXnLta
	VSnw8QwBxbv55m83W3wkuAY+Y7lP0tsN+vPgghfsrV9vYjKQNR1Rk2BDoI/iLoadm/TEHqH9DOd
	ZdTB8qVgLeAdKoiNGZ69J7cA==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr691404375e9.26.1796135368074;
        Tue, 01 Dec 2026 06:29:28 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1011034555e9.10.2026.12.01.06.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:29:27 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v3 3/3] usb: dwc2: gadget: make descriptors visible before the endpoint is enabled
Date: Tue,  1 Dec 2026 16:29:19 +0200
Message-ID: <20261201142920.49830-4-vadim@yuzi.co>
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

In descriptor DMA mode the core fetches the first descriptor of a chain
as soon as the endpoint is enabled. dwc2 fills the chain in coherent
memory and then writes DxEPDMA and DxEPCTL.EPENA with writel(), whose
barrier orders the earlier stores before the MMIO write. On a Sophgo
SG2002 (T-Head C906, DWC_otg 4.20a) that is not enough: the core still
finds a descriptor that is not host ready, raises BNA and disables the
endpoint, although the descriptor reads host ready, last, short, IOC
when the interrupt is handled.

With a host sending TEST UNIT READY to a CD-ROM LUN as fast as it can
(about 2600 a second, each followed by REQUEST SENSE) and a 1080p60
H.264 encode loading the DRAM, about 0.8% of transfer starts raised BNA,
99.5% of them within 20 us of the enable (the latency of the interrupt
itself), with DxEPDMA still at the head of the chain. Without the
encode there was none in 254000 commands. BNAs per variant, measured in
turn on one boot with a diagnostic build, at about 780000 transfer
starts a minute each:

  unchanged                                   6215, 6510
  mb(), read the last descriptor, mb()           0
  th.sync.s                                      0
  udelay(2)                                      2
  descriptor written as two word stores,
    status last, dma_wmb() between            3728

Mapping coherent memory non-bufferable on the C906 did not change the
rate either. So the stores are still on their way to DRAM when the core
reads, and a load from the descriptor waits for them.

Read the last descriptor of a chain back between two full barriers
before the endpoint is enabled, for non-isochronous transfers and for
the start of an isochronous chain. An isochronous chain marks its first
descriptor host ready last, so that one is read back as well. It costs
one uncached load per transfer. With it there was no BNA in 6.2 million
transfer starts under the same load, and none in a 60 minute run at
1080p60.

A descriptor that dwc2_hsotg_ep_queue() appends to a running
isochronous chain is not read back: no enable follows it to order
against. If the core finds it late, that is a BNA, which
dwc2_gadget_handle_isoc_bna() recovers for OUT and the NAK restart
for IN.

Tested-by: Chen-Yu Yeh <chenyou910331@gmail.com> # Milk-V Duo 256M
Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 3f3de2fd4590..848a57e9bc02 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -879,6 +879,27 @@ static void dwc2_gadget_fill_nonisoc_xfer_ddma_one(struct dwc2_hsotg_ep *hs_ep,
 	}
 }
 
+/*
+ * dwc2_gadget_desc_visible - make descriptors the CPU has just written
+ * visible to the core before it is told to fetch them.
+ * @desc: The descriptor written last.
+ *
+ * The core fetches the first descriptor of a chain as soon as the endpoint is
+ * enabled. writel() orders the CPU's earlier stores before that MMIO write,
+ * but on the Sophgo SG2002 (T-Head C906) the stores to coherent memory can
+ * still be on their way to DRAM when the core reads it. The core then finds a
+ * descriptor that is not host ready and raises BNA. Reading the last
+ * descriptor back between two full barriers waits for the stores to land.
+ */
+static void dwc2_gadget_desc_visible(struct dwc2_dma_desc *desc)
+{
+	/* Order the stores to the chain before the load below. */
+	mb();
+	(void)READ_ONCE(desc->status);
+	/* Finish the load before the MMIO write that enables the endpoint. */
+	mb();
+}
+
 /*
  * dwc2_gadget_config_nonisoc_xfer_ddma - prepare non ISOC DMA desc chain.
  * @hs_ep: The endpoint
@@ -906,6 +927,7 @@ static void dwc2_gadget_config_nonisoc_xfer_ddma(struct dwc2_hsotg_ep *hs_ep,
 	if (!ureq || !ureq->num_sgs) {
 		dwc2_gadget_fill_nonisoc_xfer_ddma_one(hs_ep, &desc,
 			dma_buff, len, true);
+		dwc2_gadget_desc_visible(desc - 1);
 		return;
 	}
 
@@ -918,6 +940,7 @@ static void dwc2_gadget_config_nonisoc_xfer_ddma(struct dwc2_hsotg_ep *hs_ep,
 	}
 
 	hs_ep->desc_count = desc_count;
+	dwc2_gadget_desc_visible(desc - 1);
 }
 
 /*
@@ -1135,12 +1158,23 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 	depctl = hs_ep->dir_in ? DIEPCTL(index) : DOEPCTL(index);
 	dma_reg = hs_ep->dir_in ? DIEPDMA(index) : DOEPDMA(index);
 
+	/*
+	 * The rest of the chain has to be visible before descriptor 0 is
+	 * host ready. The queue is not empty, so at least one descriptor was
+	 * filled: next_desc 0 means that the chain is full and the index
+	 * wrapped.
+	 */
+	i = hs_ep->next_desc ? hs_ep->next_desc - 1 :
+			       MAX_DMA_DESC_NUM_HS_ISOC - 1;
+	dwc2_gadget_desc_visible(&hs_ep->desc_list[i]);
+
 	/* write descriptor chain address to control register */
 	dwc2_writel(hsotg, hs_ep->desc_list_dma, dma_reg);
 
 	desc = &hs_ep->desc_list[0];
 	desc->status &= ~DEV_DMA_BUFF_STS_MASK;
 	desc->status |= DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT;
+	dwc2_gadget_desc_visible(desc);
 
 	if (!hs_ep->dir_in && !again &&
 	    dwc2_gadget_isoc_out_held_packet(hs_ep)) {
-- 
2.56.1.windows.1

