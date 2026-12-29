Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512256;
	b=rFzwvD8Zlk/Y19DdYDPgUxpcQIMjmQh3Ntq0oNY+lNFz7TkmR1rXZrL+mkV918yDZqDg
	 Tch7mi/He1I1wWcxuGUsokmcKPpJlPB7rpM9WZyGA9a2gLNf98kfVIUNlWUrX5Zh346tk
	 Ji8Mz3BnBhKIOBo6CRA56t4KCUTjGuFKI9kBn1ktBQuzDSYDhoA34Mw0/tmj0iv8821L8
	 ZFgJdX5rfVn0Yf5ptcpBUxvGZRge1OYDIxxZvtdfhmSh4L9zE3GJtPPm5cCNZQVXDLD4G
	 8FHw1NKCrOm35D2GCvP9K7z9KDlmIIhZM1fR/eTCOEGHxxFRweX0R71KftjW2ka/yTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Mime-Version:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
	b=mDjHtFx68hK3fDH0TaE7tcGf3gvxg2p9ygugDgucxDQ6kvkLV1NFPw4wOozaNqULRllP
	 YhdwnG0EC8thCIZcaogeA1TDU1g4GmZH6MxvzbP6mXH5Wxlhumf8hfEt1DJADUxcvdY4z
	 uYk6R7PTtegtPkiJWDE9gCUsGFLIRigfhx7SW4vjXDwnVVInCnOfgHB73kczFM+/fQyuE
	 UNsDyqQlHJuBAzSAiwnUcXZkH5IUPDsMj25Yyjxm/ESJE/wk9RgDuRP6qkyJ3R/izpB4+
	 BaMJivBBVWiec01vicI+06pkSeFgsuHSA4+qpMzjpYRyruaCTR0xf51EhtzRIxNQzDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EI4UV9kE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E14606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 02:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EI4UV9kE
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b9149a795dso50394097b3.0
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 18:44:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512255; cv=none;
        d=google.com; s=arc-20260327;
        b=IQVUZI2MbLJRQcGC+aubttEtZlD1ekz+r8RVwsxg9AGgpZ/11pcS5zZp/K6mwokd08
         kZmcD1a4wWyyKCTrOjZKc+Gp+R3THjueJvWBJ+3DpMucSmDGR9DZe7guhUToSCPw/FvM
         h5M8kbvE660kyX4hMOnTr5Jy9/Y6jc+cfU99YXq1EacirSSumbWvWbc/zrhk/0rOXZxJ
         rSgt049m7oUC6HBBIjrHo+pj9yJXa47MH2k/dn4vcxdykwm4Ash4IcyXkvmeJ3bDZplI
         yC5y3XMEjZnLW7dUhTqE5OjpKov+V9tCipv6XRti60mUQ4uedveMlTh1uTim18zIw9CI
         CaFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:mime-version:from:dkim-signature;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        fh=PcBbEIA2V0lHPiUw22V7tSOYS3Jlp/yf1yWXMTMuJcA=;
        b=ZYbmJvtyigcdHfTnsWRBfSnk/zTD47DGWyHPHbyOhyLNpQLPpXo7tHryzN53+plW0n
         rad6kpROmII94e0Fkos74Dsw5BhTUwGsDYd1WCn8rH8VtYChLq6YNi3/xEUqCk75/c7D
         1MmmDOpD1pOoXcrGpkzrUt/p6q6DUuL5mAX4B0yuiB5WtSg89ejRdLYklrYhM8tREIPx
         Ou5/N4tBTOz7XvvAjq33g/NHbfDd3csK/vbHSceocBNaCQ5txYxE2nXgnA+eET/wWzYW
         kHXMyD28ikhX6wjXESrvLsVkYVw/ok0vE1WE1eK9htOVk9zbokqjzSWD+j7hmyMecLOW
         JTGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798512255; x=1799117055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        b=EI4UV9kEbiz9jhy4RuVQjIgpcEa+XUF1FEWzIFNx5lavnNOlFdUSmbG6Yk/OgMizgJ
         /9mhk49TbbgPvaGyzQuh7JJ9Dg5wNZWunJvTOe6C2tD4dDOSqOt6wPzKCI6ls23Ch8hD
         tAX4QrLIl1ZlXqkEnfJLLdGxxOS9IR31ptZE3dYGvv7Oo1qA5Nlg4Wg2HNUX2QBvQveE
         DEzqgRt9aJ1rZaarpoaBqujQnZeFNiekBF+F9mQ0o7bfyokJgMGppoee7FV2vRMAEbjU
         5K4E/aoZKJ3o4gCSjrejV9BjWLFxU3wlNHpAmjm+Lahn5CuhO/dsjD41sPFF3fs0ozj0
         c1dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512255; x=1799117055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        b=Url3Er5TPqj65cuL5iWJZ+zY8dY+JSIx+OeEGr0Eidw9k+7cP8HfHwkZ5SzaD8ejnw
         9ngpHZRaPuBYXFod91O3bfw0cAMPQMurogW3vUoRJC39CtntK0CowMr3ZGTcut+OyYYH
         HtjfczGD+KLo3m8ReTIVuAOiJ6SiGsNpXi4ta8UfkB8rjmbz5uR9FtwzKlz8d7sRadDO
         IlCUWA4Y8FiKXZaNmXP/HIvwrE8/4gRJT5GXneK5mxRoqybpbgiVjkT8QmgmBxoOrC0O
         EW6H5UXtAwdtn/gEjM9J+kScaU32O9UVExl6zp3w54Vc3gUVVcUOx6HwZKPuLeKEwjLV
         1EKQ==
X-Gm-Message-State: AB4q+uHGfCg5qhpz3iOMWGrTosE9G/7K7tonK8MYQ/21DVWTU8Ar4DMz
	EhOGLT5vyHTF3BH4s9f2dHHnR7JnnKUXjk3E/LlC5gFzbUezXg1GCLQoUJAab3MscK6Q2qX4Rh8
	JH8Z456beHvwIeRWuP8caQun977n+q0kiDV4IM1rx0Q==
X-Gm-Gg: AZFdTZdIEH+IqZJcCNYOSMY8/0ydtbcfdWpzWg+HuWvLraauublVIfZBFcumavM9neE
	1hPslyztDDBMyTIBd7kRETgoJBVlJ8DdU0T8IwkfSvSLogICAMyHLDok9CrD0WiY2IPt9HlxZW2
	yx69s6sPYxkAcb1SVKBrxouQY+DaLvYJFDUtnqdsVtYOYPZ75Co0ZWOTPj6a0Y1uU6wWU1uWFGb
	wpJ+KpTW1+qNXupnEJPd0N7xUDoREMMKMaaLQ4I3ltrUeaHdXKa/HU7pcXck13cbPQonkQG74pG
	u5oeGjcoNig0+auaDEbhp9DnzvkTr8/T+DBkj5U5V3nMPQUeIApZXkTtXLg6eRKoguvjQXF6azo
	bjZFVvII6Z2jvnij4pwT3ZAqRpH+Hcklg8+4Vk7w8e+S5jRI03483O79tZzg=
X-Received: by 2002:a05:690c:c512:b0:8b9:45d8:e098 with SMTP id
 00721157ae682-8b945d8e90fmr35450097b3.19.1798512255082; Mon, 28 Dec 2026
 18:44:15 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:44:14 +0000
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261228183443.GF2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com> <20261228183443.GF2550@sol>
Date: Tue, 29 Dec 2026 02:44:14 +0000
X-Gm-Features: Aa3M54oocKfV9-z_zsmCW58FTam_HQYrKznfqhsT3_hgLVDhBILAG2gqBrJSDDs
Message-ID: <CACnXVncWoEQexdG=JRrN1Vh2-w8ZtiPNctS+jzL0wfFqU4SCMQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] riscv: Use Zbb and carry-less multiply in scalar
 crypto paths
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto <linux-crypto@vger.kernel.org>, Jason@zx2c4.com, ardb <ardb@kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, pjw <pjw@kernel.org>, 
	palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, alex <alex@ghiti.fr>, 
	tytso <tytso@mit.edu>, herbert <herbert@gondor.apana.org.au>, yuanzhu@bytedance.com, 
	cuiyunhui@bytedance.com, davem <davem@davemloft.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Eric,

> > RV64 CPUs can support the vector extension without providing the
> > vector crypto instructions for GHASH or SHA-256. RVA23, for example,
> > requires V but leaves those instructions optional.
>
> Yes, and that's a bug in RVA23. =C2=A0Vector crypto needs to be required.
> The RISC-V people need to get their act together and stop the pointless
> fragmentation into two completely different cryptography extensions.
>

Yes, I understand your concern about fragmentation. I'll see if
there's anything I can do to help address this at the RISC-V
profile level.

Unfortunately, there are already CPUs out there with scalar
crypto extensions but without vector crypto. For now, I'm focusing
on making better use of what's available on existing hardware.

Thanks,
Zhanpeng
