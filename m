Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782886;
	b=TkGglCyoS705cgtAvaO6xAcbP/7dZ2CSe+T+LS40BEvMaoH38bN+aFRk6ApQ+f3f1gZE
	 JamLLwRU0MO61dxbT/UnxS16IsaS/yVZ+aUd/4mxa3yLxOyjhrBdrqVFWjZZa8mjpAlMT
	 j28szYDb4NIv4k37ndQ8ou9E6vbWPJ32ihuRc6ujcVOduVwRuC+r6e2+EsQQ2+0OS2lre
	 rpm3da0Qsid2UDi86iW8PzYSrWdiinEg27BIUnCtyyCAA5GSQNF8RMoHwcg2f45bdl41i
	 V5hzhlYd6awQI+8IEPN9SqYPGNDFApgMLkogzyT9CDyRnzqlkbXV+c5P+jj7QIheTAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782886;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 To:Cc:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0CpIZsV9rrd7vzMx9HQm6YHQV1QGKtw5T5oFzqnTFAc=;
	b=jAB9g+A47u2o/A0Wa04d+a2sIW45WNJui2PNHp5bd4Cla6fY/k8ko1QM2ljEvirOuBuz
	 3Xu4D7XACrGBCUEzglnAdIHKwONehs7tiRpsNvjYBmej+HhTbsLuiaO2jnsO2OUGt7d7x
	 OHLyl32PoGU+VJXhru4i96orp9MzHDP9A9QNCBjiTIymMPptbgu2ByoQzwEPh+YMuZU9/
	 bagJpOsuz4zTqKil4+cEbYXq0lkYwE6Up5fAsuG23B1IO1mfX44gxsmVdQ8mQn+CEjOXp
	 lui4qn/j/d+j4XXQbK4NrdQj3Fq450UzXm02sAs2pQ+OUhP1yE8QZRcCLcIcugYp7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6bGRGP5;
	arc=none smtp.remote-ip=91.218.175.200
Received: from mta0.migadu.com (out-200.mta0.migadu.com [91.218.175.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBBA606A31D
	for <sophgo@lists.linux.dev>; Wed,  9 Dec 2026 02:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BBBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6bGRGP5
X-Envelope-To: sophgo@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=teUAbOUHCXU8pI67f5Cp8Q72+rKVFFTXA4w+7SQS4x4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796782883; v=1; x=1797387683;
 b=K6bGRGP5Y2NcoC9GXHOV4LEIhqgbbGKl8omiLJiORPcrlhmyNS/q9XohZ28MMtpDEILLzU1w
 gmzVVMcbrheA4CT8nDH/eenWMy5WuDAX4oCnWD62pk6PftDxjepScVu7g3ykjW4u0qzGKMCiwJC
 KFHiFY4fDVJBpN62xEIn6xJw=
X-Envelope-To: sophgo@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1d3db24e48ec3e68;
	Wed, 09 Dec 2026 02:21:23 +0000
X-Mizu-Trace-ID: 1d3db24e48ec3e68
X-Migadu-Flow: FLOW_OUT
Message-ID: <eef5147c-f5e0-4337-aa16-b5a5f58e6e48@linux.dev>
Date: Wed, 9 Dec 2026 10:21:18 +0800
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
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>
Cc: Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>,
 linux-riscv <linux-riscv@lists.infradead.org>, Han Gao <gaohan@iscas.ac.cn>,
 Hiago De Franco <hfranco@baylibre.com>,
 "sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
From: Chen Wang <chen.wang@linux.dev>
Subject: [GIT PULL] RISC-V Sophgo Devicetrees for v7.5
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hey Arnd,

Please pull this dt changes for RISC-V/Sophgo.

Thanks,

Chen

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://github.com/sophgo/linux.git tags/riscv-sophgo-dt-for-v7.5

for you to fetch changes up to 3280c59d9c37d27f7fe0b327f1d54c9b932dc0c3:

   riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay 
(2026-12-07 09:10:59 +0800)

----------------------------------------------------------------
RISC-V Devicetrees for v7.5

Sophgo:

For CV18xx serials:
- Reuse the Ethernet overlay from the Duo 256M for
   the Duo.

For SG2042:
- Enable the RTC on SG2042 EVB v1/v2.

For SG2044:
- For SRD3-10 board, increase reset-deassert-us
   to 50 ms so that the PHY is ready before its
   registers are accessed.

Signed-off-by: Chen Wang <chen.wang@linux.dev>

----------------------------------------------------------------
Han Gao (3):
       riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1
       riscv: dts: sophgo: Enable the RTC on SG2042 EVB v2
       riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay

Hiago De Franco (2):
       riscv: dts: sophgo: make sg2002-milkv-duo256m-eth overlay generic
       riscv: dts: sophgo: add Milk-V Duo ethernet DTB

  arch/riscv/boot/dts/sophgo/Makefile                 |  6 ++++--
  ...g2002-milkv-duo256m-eth.dtso => cv18xx-eth.dtso} |  3 ++-
  arch/riscv/boot/dts/sophgo/sg2042-evb-v1.dts        | 21 
+++++++++++++++++++++
  arch/riscv/boot/dts/sophgo/sg2042-evb-v2.dts        | 21 
+++++++++++++++++++++
  .../riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts |  2 +-
  5 files changed, 49 insertions(+), 4 deletions(-)
  rename arch/riscv/boot/dts/sophgo/{sg2002-milkv-duo256m-eth.dtso => 
cv18xx-eth.dtso} (66%)

