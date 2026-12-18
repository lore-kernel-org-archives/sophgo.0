Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615329;
	b=KyezkRMekbcsqrfSHNPj4c1n3Fc0wL2RvWwvRQOC68gtts8WlkOlGHiAw59cM/gX5EDE
	 hCxGFFg3jB3IwP31vVd+47aRqMzyD8REfDEZI+QM2xM0dKcFPnx5SrVv1dvR73eQJL1oC
	 nQBpu0e9/SCbb0hY3tZk4dFFD0ahRUojAdt7H4XthexYf7iT4Xf0eHMB7h08oxTdEi7Cp
	 OaIJttouppfT9R/qUBLyHCt7PdPq7TepR6hyzzbc0iq58/M/8iC8tWEBvp2Uyu0FmzDTM
	 2LCd5cSvVNuZ25Lu+8sG10Dilg5oXA9jC/v8XzD4V9R3ek8CV4eYf0EUnOKpRAoLC+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
	b=1Eig33toWWzrDKtCH7cMo2NxP0ADoOIyyodbsSj82upT9oK4kJmeY2DiasQRHEn6qNgg
	 KAR3OFgCmdqxAOfTNQKjj+Zr7tX/6U2gRBT7LYJ9OME7y2XlyL24bAAtas1w4E+xLeuTB
	 FvgzhZP4TxQ3Sv+9l64jcpXCf7e2QOEBD/OF3Wn0TRSMvqCfcV+AY+cYTyRVNh00jM/yE
	 M4ttOB/+8pgUsQFewUTce9iNSCdUChVlCQlg9hdTIq/gRLNxrM3xUXTe62NY8eB3KCdIX
	 hp8IW9FAkT2ZxYvFpK0TYFpFiHHZcjcRqVbQQYBnN1x7ZsQ7yGy6ZIl7MooBNX8mijg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzWZiz+9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8A2606A32E
	for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 17:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8A2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzWZiz+9
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3bc583ed90bso2130311fa.2
        for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 09:35:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615327; cv=none;
        d=google.com; s=arc-20260327;
        b=HkkOotEnjdhS/fJlh4bnYTILIaZqF8zcHHV8Zud8oHjug6BzBzzcKw8dfhA6EzohUV
         4NF09d5fkThEpuAmbrhDVX5xRz4LO2GBMAfYVmF+v+1dBbVm6XPS2dMwMJrG9CA0BWzG
         zGrUf21KxwYJUVqrLkRdIVDx0o59uhRuWwsLpwLZF59u8dxm/qqjtoGrKEzVqOyPKdpR
         w7pGq9dz8U1Q0FAGChjn+HtaV6S9dax5uWXJcS7e5m1Fg3LZegqN1gtnJgKDYnYNdDyg
         LJ6+R8yzH+fqvP7tODhe2JCjaTurtds3rihSeIpaQcF1xqbuw7oHvRYIKF8kCfY6N+zy
         9heA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        fh=wvQmDO4lHijPyvHGSZiRkl1p+5zL/V5KX6akdkH/J94=;
        b=gUdGoE+c6SjXpDDQaijWKgyKld+/jIdqkw8P4qt7O3avZZPLiQRPtra3m3QuGef5tV
         hwcrba5dd7MwLWEjUTUElpiUkkpw10xXlRsNKh53xpyEMoNlc1FdMlSRzAORzoxXljXq
         +xohp2Xp5VlFEeRL9mNahAksmfIJN5yhkZeGpQyN8KTbdpqD+CiPi0z1fEvNwTK9y73H
         I7lCK5ACV2/fOAiWc7DCdd5ac+0DEjVLoVKLKgNr/UnSSiQBNGHOWSCp3rvnIG6o1bR0
         shgbygRcICabNhKi3nLJGqhl8oX09pzDi7gKImlmeuFPzoePkAK7HXzHTKq2ak5a41y7
         XSaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615327; x=1798220127; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        b=yzWZiz+9zFlVhWD9zg+2j//89qnzXhnntqrhyqKGaJXVVOj5abNjNJGfr/8r7+qwS8
         jwm3HffR6RB8KhaGtvUdXOXgJng5buduzWDf+6h4OnLIEfBQRdZhjciT7yTe8NZjwSNA
         psWImGKr3UT4UdCnxW2Fv+AGqEHsySJzWCvPq6XOqI2AEHJDGGkYs7nnxY0+fAnnz6n1
         1iafFYMj0FWnOaVocnRgCYeVSsaPE4m9FqwjiNoqPdD0D2opRFUspUPJqvhOPc/AoCoi
         m0KmySuAV4HsxwU/15i8/4rqC10OJlkIgRzpW0Ml46Mzu6IYMpckO+fLxtCjcjenTFiH
         zidw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615327; x=1798220127;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        b=B7YfoCaU6w7AKiu1fNrsR5+p6LUPtitCfTu1Mse6tsbMYaBcOEqJ8F739n+7MOIxn+
         qzBqsFdy/rBiqBUhfl4708+YrzmqabzPcdhggxhixOzgCnHjI5hb7mBSuUFlE/djlHZn
         uPIr4+IkCky9JHImnHsnAP4u5he816Mj/GisoRe6P0DL/r/lRABclOkVmBOW1UqhA1He
         eey0lchBZzKVHKkcc3PryWiQ+ZdjHI/H04faTMjOXBd6hIncUnbpF42OumHoFrJx94A7
         lS6RWB87V5yc7P7gZjN0WZ27QsYckR2zH2grRwOa7JLfsBgx080pLuMMM5WejeT7UZVb
         qtPQ==
X-Forwarded-Encrypted: i=1; AL+hErFBX9IHPgElfjahBSVFQkLg5ULWQxrN6MPiumIrI8gYr6N24x87AuCWKh7V54vTuKKYR3SeHCg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHw8XVfhQRC+9h4jJP0WW0ikszMhuMnp4FQjJuSfmhcF9qKfe/Z
	S62p4RA3T6apXlDSyGsBw859kigm3IPMUGrWGySU6pTB93DJH06bc85hkZAjzC2xLdINOzVik1e
	04wgvOEfqYICNk/tzAUQsdrSBdY8B3Bw=
X-Gm-Gg: AZFdTZeyF80Z0o+M78zcDkua+VlTNLA5dGBfSUtanQcRHL0BJQXIfz8iH4mXxW5bC0S
	nC+BI6apIrScJsIMwHR8lInN5s3Y3yM9Jy30aUBRdNrI6TWFRISLJrD/2WjWeV9VnrcIugHVw1p
	/5DsrS8fsk9EnjKS0Mct7OgrMF/C+5jUfhuQcoBHR9LHQOdVE+qKMiNcs7mNQRw3kN1PNer3Ekg
	ARbd1VWdS74Y37qeWay6wEupUtmGzppEs525LkQT9XNooJRwiDBD8t6sTN2Y7z01i+qVuSlS8Og
	qvowe7tJkr320/KXsQ1ewD3claF6w38uY263EZ9YQWuJJixdEKkh6bAogeT1pcNKl/JVUAAQWCG
	5kR0J2AGSBrj5tsTmHFRDEEyFMhKXHG1B7MM4qdQV7oeEHgHyFddALBSEtWDE90T/E3DxqRcixc
	J2PITVDuVA5WiI1qtk3yVNaiLxJ12z6HKozotVDVi0Fw==
X-Received: by 2002:a05:6512:3a94:b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c55ad94ba8mr1797502e87.2.1797615327315; Fri, 18 Dec 2026
 09:35:27 -0800 (PST)
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207060320.56248-1-chenyou910331@gmail.com> <ayHiqiWa-ruEQOgZ@vbox>
In-Reply-To: <ayHiqiWa-ruEQOgZ@vbox>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Sat, 19 Dec 2026 01:35:15 +0800
X-Gm-Features: Aa3M54oAyQlGTFQ7F5sQjnT_N-wrYspF_HH3AXz5iRukSYeYSHQj5SSs5_tcTuo
Message-ID: <CAKspUhKNGUeKeOESnBojwkn35FMd4BizZCWuzU=j4a7QihBfkA@mail.gmail.com>
Subject: Re: [PATCH v2] usb: dwc2: Skip HCD PHY setup when a role switch is used
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "inochiama@gmail.com" <inochiama@gmail.com>, 
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026, Thinh Nguyen wrote:
> No, but please address Sashiko's review (only skip for USB_DR_MODE_OTG),
> and let's wait for Inochi's series to land first.

Thanks for checking. In v3 I will only skip for USB_DR_MODE_OTG and
test a host-only build as well. I will send it once Inochi's series is
applied.

Thanks,
Chen-Yu
