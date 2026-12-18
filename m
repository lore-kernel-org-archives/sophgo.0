Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618267;
	b=g9efqi14VAowaktBQ6ItBxW7Va9FFjNkema7J/VTzwTBIMFaAQCmTGnKipu1pKKXU7My
	 u6kDwZXpl3XF/xSu5xTlosHJmR2lx+EpubeFJUTPnoVP0Dfq0H4K4l3mioKCDmnlDM4qi
	 ZoEIvH8gEkQZdec9u4tHOy7wwMzcJNqcx23gIamEQqTg9f6YHw6/XosgBXnkWU3pUKyPu
	 4cczhB8TgdLYEWGBUIgDP5HRZVPDNnaQpPmQhM13oCbhcuwXaksgCRWWy2kAI/5QprsDk
	 I1lxpyhIjGtmj7CqSB4rnAK+IT2r4CoysuHhnT+H5qXGmjP6uFkiCQMbRtdZS7hX5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
	b=AoKV4NLdtBNejzQ6+Qh8k+jGfmjOqkqG+zkVaWThW2zpJkNc0IwyDQ8OenAmoAJwBuk8
	 x8FrTpZMD9XGGGea6IOgCs6lteSqgukNIA4pK7UJNq/yDSpyRKlEwTiMJovYPIcNLmUJh
	 PwsJNDQuEKwFXa8/3RvUbmmPnFNNkxTEXo27zAOQUUqT1aSfPx6C7Nga79AjYbTehfje8
	 AnnE0IhikieSAyVZdKfycDqI7u3c9rqnCnQDxJdSUqwtGEBicJ+AKkZM/+c3ydB4x94A4
	 nIaGowlPXVpWEmwKwShXA90ROiXOODq1xu1M295fu/ZksnjpmIVm3tiT+rhj/RHTXrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b="FD4j/7Nt";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1F1606A32F
	for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 18:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=FD4j/7Nt
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1388661f8f.3
        for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 10:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618265; x=1798223065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
        b=FD4j/7NtymQP+DrZQ+rSl1gjU/fPLyDD0P3Y4CBbeWOnZeTmm7v7KzkxBb7vmEV6yR
         wPidyVoOPq5sjWoGp0OsULc9v8AIIaFj2yS9uR+TIGxGv5Z7U6yTEq8nOOUZ8HxrBKsP
         TgSFpJX3sskpMTnawfXc2/HtTyMQ9OUNipv24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618265; x=1798223065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
        b=Lqv87GFEHLjWuW0dQ6kxrLjLnM/nkvMoU/p7/jrWIOSmzaArDZIKV1fvmqXjFkqtsP
         jgjFLOMnzUvJZQWCHK4QmFbXSfRi4wXh5eXjnzxW+aaCT9SsCBIZH+uJ6tXsLGWebnrt
         7IUCNjnTwqiortKetaDKkl6qrBLqjykw3kKhH7XDNU+2JO49en8rYYd+vbGzlWpJPLjX
         6XYEhXU/34qNqKfaz9LTXa/uPTCvTCcgBAO7xDtzo132XP19BR9kQxlUio3SVRFu0Ka7
         Rk4TjFxXaFkeUnn6DNQMC2CkJNNKBTiBNLbp4G1Tw8DlfolfQGx8RwNETOGmGmAS+Uyi
         UD3g==
X-Forwarded-Encrypted: i=1; AL+hErGVUC6T7oDUQL48Vy917ZZG4hbl1b/l/sSvtnoRt+TCL0rTkDGp8TS2GjU2wWE0QI4QEI3OWcI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHn2yQqkJYfwDoAFfgmGzZvcCYXusRVQVczI06JCfMaruo/jdV/
	QZ0KlOMhnzd5X6aHPnzIbkuuRgISBXyi/toTX94Tqn4BPc5pv6rLaTWkKP09b7lNVbg=
X-Gm-Gg: AZFdTZfUmo7a2W+VJfSslxHY1zbtbwjvr00ssVdlO+pXT+nE3s4B8Oe3lQ/uerbNiRA
	yItIr3DI/MRmynZIX91jXinNWY1z9KnJoXZqYRW+lmSWw/JgiVohK24gvGl+3N9pgDOPKlpKH59
	nl5QvfKMltpChhGsoM6TT714LCfNs8Q4zv6wplthNDEgJ6tOmMdeuU87F1U9N7sRyXrkApsMslA
	wgYbe6ebk+xjVRuLyf4MEfAGb7hTZYKLqSGjuWQGo+WYSe+KzZnj3pVReXNa6DzwkY1RIpDtvc+
	LaU8gYyDTgP8vTloV9Y8iLvSzypw94dWo0gX1/wwegjG5WRDgJj/RK11vlimdxX8/6yw7ircXWZ
	FzXEOCs1MU/tTm+2RSo2Ekve5RCnOJ0CLwcHsEGVhMavV8QfOzqm7vWlM7QN+PHJuDoiu5iOaYc
	PNjZZHymOO9J6qYYCN8EdFYNpbgEKYf9ZE4Zm/O172IqY1QlhoMgPJnrssap2w8I6ZrEovtmt/1
	P/9RC/6m6nKCgHZjO86Uu/RCp4m6nKP0+opEEQ0nrhEsMojrgZhrBTv1ylzlPddkpi3e5OUhw9q
	EIcyvG89nCucQAItZJxUNMsulA5Da9Zhene2qIpB/RO5HF/xfM6JV+eVorm9319mhzGtsuCSxQS
	mviZhMuX5j2/c3bifPf568SAbJTDN5NHy1xhrknbPA+K5Ettap4pMWD7K7x9HXxHp3otz1SFyJl
	o2Y4+wRLUvMvNFgxCZdR9iZYWOHLPu2KvSG5OyiuSIQ88=
X-Received: by 2002:a05:600c:3f0b:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd9e0efa5amr95607805e9.10.1797618265061;
        Fri, 18 Dec 2026 10:24:25 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:24 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 0/5] usb: dwc2: gadget: descriptor DMA fixes for BNA
Date: Fri, 18 Dec 2026 20:24:16 +0200
Message-ID: <20261218182422.49650-1-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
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

On a Sophgo SG2002 (DWC_otg 4.20a) running as a composite gadget with
descriptor DMA, a BNA on an isochronous OUT endpoint (UAC1) never
recovers. The core holds the packet that met the BNA and raises BNA
again and again. The Rx FIFO that all OUT endpoints share stays
blocked, so EP0 and bulk OUT stall until the host resets the port.

Patches 1-3 are small fixes that patch 4 relies on. Patch 4 restarts the
endpoint after a BNA. It drops the packets the core holds and builds the
chain again. Patch 5 does the same drain when the endpoint is disabled.

Mainline turns gadget DMA off on these SoCs, so to try the series there:

  --- a/drivers/usb/dwc2/params.c
  +++ b/drivers/usb/dwc2/params.c
  @@ static void dwc2_set_cv1800_params(struct dwc2_hsotg *hsotg)
   	p->host_dma = false;
  -	p->g_dma = false;
  -	p->g_dma_desc = false;

I tested exactly that on the SG2002: drivers/usb/dwc2 from usb-next at
9357829ac604 with this series, the change above and test hooks that hold
interrupts off or hold back the function's requests, in a 7.4-rc5
kernel. UAC1 playback ran from the host throughout. The series applies
unchanged to today's usb-next; the dwc2 commits since then do not touch
the isochronous OUT paths.

- 100 rounds of holding back every request (empty queue), 200 interrupt
  holds of 3 to 40 ms and 5 holds of 3 s. The stream came back at about
  1009 completions/s after each. The host sent TEST UNIT READY and
  GET_STATUS on EP0 throughout: 79787 and 47739, none failed, slowest
  57 ms and 40 ms. 179 of the restarts came from the OUT token handler,
  after a BNA seen with the endpoint still enabled.
- 30 stream closes, 3 USB resets and 5 gadget unbinds while the endpoint
  was stopped, and 15 unbinds with the restart's drain skipped, so that
  ep_disable found the packet held and drained it. The gadget came back
  each time.
- 50 interrupt holds with the drain limited to 1 us: the drain hit the
  limit 79 times, and the stream came back each time.
In all, 1206 BNAs, 1061 restarts and 1113 drains. No drain took more
than one packet or 46 us, and the core always wrote the packet it took.

Chen-Yu tested v2 on a Milk-V Duo 256M and plans to run this version
there in late January.

Known limits:
- Only tested on one core. A completion that disables its own endpoint
  during the restart's giveback is not handled.
- The drain cannot see a packet the core has fetched descriptor 0 for
  but not yet written back. If that happens just as the drain ends, the
  write-back can land on the rebuilt chain, or at ep_disable the packet
  stays held. I never saw it on the board.
- A BNA seen while the endpoint still reads enabled is left to the next
  BNA or OUT token interrupt.
- Patch 4 no longer flushes the Rx FIFO at a BNA. It relies on the core
  writing a held packet to descriptor 0 while the endpoint is disabled,
  as the SG2002 does. I have no other core to check this on.

Changes in v5, after Thinh's review and Sashiko's review of v4 [1]:
- Patch 1 of v4 split into patches 1-5; changelogs trimmed.
- Patch 2 of v4 (bulk and interrupt IN restart) left out. It works
  around descriptors the core reads before the CPU's stores land, and
  that needs its own look.
- Isochronous OUT: the packets held at a BNA are dropped, not delivered
  to the first request. That removes the held-packet wait, the second
  chain build, the stopped/masked state, the drain retry and
  disable_count, where most of Sashiko's findings were.
- The drain uses a ktime deadline and read_poll_timeout_atomic(), and
  wmb() orders the DOEPDMA write before descriptor 0 is made ready.
- ep_disable drains an active endpoint that is not enabled, not on a
  software flag.
- OUT token handler: check EPENA before restarting.

[1] v4: https://lore.kernel.org/r/20261205130225.341741-1-vadim@yuzi.co

An AI coding assistant (Claude) was used for debugging and for drafting
the code and the changelogs. The tests ran on real hardware, and I have
reviewed the patches.

Vadim Yuzifovich (5):
  usb: dwc2: gadget: write isochronous descriptor status in one store
  usb: dwc2: gadget: skip per-frame completion on EPDISBLD for DDMA isoc
    OUT
  usb: dwc2: gadget: mark completed isoc OUT descriptors host busy
  usb: dwc2: gadget: restart descriptor DMA isoc OUT endpoints after BNA
  usb: dwc2: gadget: drain a disabled isoc OUT endpoint on ep_disable

 drivers/usb/dwc2/core.h   |   6 +
 drivers/usb/dwc2/gadget.c | 235 ++++++++++++++++++++++++++++++++++----
 2 files changed, 218 insertions(+), 23 deletions(-)


base-commit: e6fe05cfad675ef3c025519e6e5981f7273c6afe
-- 
2.56.1.windows.1

