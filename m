Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112646;
	b=OHXu9u2sYzoj+hhHO2OvfMnrJ23C12HnHgNek2Io9yDr9/aUWyNKrrSQEd6nptx8O49N
	 WASLAl0Ph6IjWaX6nr55IitbWv2UGYvgzxn7ppFCsQWLq5gXt2REb7WMjmscFH1vWdt4p
	 bffY4IKC3es63dGj0v5ZsbpNGX9mv4+6XZDYbPKD9mVRfTlKIdzALCHkgoFqKtkceXFgq
	 RIH3rBCb1i7euxMyhmziaHQkvMu/mgP9zq0YDP/+u2GQ1VYIvggUokNhDNWaTBqFCtBom
	 qyMfCLwGUx67H3QBF0ZBfV3GNHNEXtPlInczA82S0MWfY43SRkL/8qUsgQaYEYQWRxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112646;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 To:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/GayOADvjCP622pDqQmmvW6gRbNw1wuNzEx7g90gaII=;
	b=F5t8lMLhxxbO84IzmYMhzHZQfQma+68aX1WAByCEWaY3ybpF+L4cOz81XcZBG5GGpYUg
	 CSHCZg8Zx/Ut3puPFBaAm/7/HmV85+5wi9XLZgO1DLdeuc2bus7b5+ZXLVbrD3G/wnykD
	 lpdb7STElq9BmjwDcomSDrW9MzCo3MFUrOiI4bTmMZIQLtAK0gL5u+A2dRv1d8hYkRRaE
	 ZOCrbJ9GMPv8Hi3uUyA9bAi9t8uAaMxtF00MwLsj1YuopTPBnLbMMhQZN46lwUPB9qG+p
	 iDPu2Pe7hVtuJzgwAO0xK0to1HHonPCZVFkbEivpYxA3FVXxuxPxBiCq85v4E3mESdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gbv+vPAZ;
	arc=none smtp.remote-ip=91.218.175.249
Received: from mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D45E606A330
	for <sophgo@lists.linux.dev>; Tue,  1 Dec 2026 08:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D45E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gbv+vPAZ
X-Envelope-To: sophgo@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=CXX+PHpL8XA5nEOK0z/O73Mh8qNeCOo9bfKw7MbFT+I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796112644; v=1; x=1796717444;
 b=gbv+vPAZC8R+jP8uiHhwfkLX1/0QMMfJ2IXczpUVPfcg3ECrOx4YsbCfJhgLUtooNGP9ztoE
 PbvwDchfZ50K5iN6hs72slzUR+oLboFdd1EV98VEC79qhHaDifAhCSvkOBFGobEMKuISkhxQJQm
 O/p3DQSQ9xk7z3vOSHKw3hMM=
X-Envelope-To: sophgo@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 84ac490239edc424;
	Tue, 01 Dec 2026 08:10:44 +0000
X-Mizu-Trace-ID: 84ac490239edc424
X-Migadu-Flow: FLOW_OUT
Message-ID: <fca85bbb-c14e-4720-b7b8-0190a8755dde@linux.dev>
Date: Tue, 1 Dec 2026 16:10:41 +0800
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: "sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
From: Chen Wang <chen.wang@linux.dev>
Subject: Linux Upstream Status updated: Dec/1/2026
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Linux Upstream Status updated: Dec/1/2026 
@https://github.com/sophgo/linux/wiki

CV18xx:
- PWM driver v1 submitted, in reviewing.
- Add cv1800b ethernet support overlay: v2 submitted, in reviewing.
- Add USB DRD support on CV1800 Series SoC: v1 submitted, in reviewing.

SG2042:
- Keep gates used by firmware enabled: v2 submitted, in reviewing.
- Enable the RTC on SG2042 EVB v1/v2: v1 submitted, in reviewing.

SG2044:
- eFuse driver: v2 submitted, in reviewing.
- Increase PHY reset deassert delay for srd3-10 board: v1 submitted, in 
reviewing.

Thanks,

Chen

