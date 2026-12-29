Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512542;
	b=ZqopT/MwSNoX9dG/PlJhgabniC/URsQsPwsJzzJXQZzFLkZPpU3g0ooTDkyon+LWzjMC
	 PXt5+tEeXDg8e6PbHjwGxzU/911qOCBVb1rv8AcvB4aMMCpUOayE4pfTco0U8OWVq6eCe
	 YS0OGFi0OE5Ijsk+4PWE0Hq+zecOgNJLkE/nZjpfoPKYyt3qnaxBzejjwa7l/MkKHoQJu
	 T/nlxSTJfIY8kKkYVqCF0qXULvAMtlISBofVTGeCqjEUdPH2ELOJbDxbTk2Ev3gSNKxKH
	 c55fGso6X8VODOwSgB6ftB4QHcvHeQVMpQKJajXDJYyB9dWX2TYkjWANeiBsFnKB3yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:From:
	 Mime-Version:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
	b=LMamMchQixDReTLYtmowBsf+bhaz3w7xY9qJYrcwA5V6y8hrlc/szUPiOsJFGH4UwCF7
	 4V+qPpzeRCP7mCy8R0HtKFN9uKKCZy8JdSjWyh1zW0zswojY3YMPZ41XqXDMhf2CMhVsU
	 1IdRBSJX/UhYADoVqN6AnW8TZGDnqtSMyjBTu0QZTrQBKLLJoCCzRsl5d77QWzMF1TuF5
	 r/FUF8UQI2ZjqaYK2GDkKww/PZSzYgkkar6WrAZU9VuKKmlmbGSdA1A84JOjUwt9NVBTy
	 9/3enPl6kaWGltxBuoCMCPYqZKyd1Vl25M0QKcktOGzbf6negeCQ7GR2o+hLP5JmKzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BOuoPqIl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F27606A335
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 02:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F27606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BOuoPqIl
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b8fc7740fcso52478367b3.2
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 18:49:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512541; cv=none;
        d=google.com; s=arc-20260327;
        b=h4s/0WtO+WiD2+pEFXt7m0uKeclHHwlp0GqQmiV14kPeqLTkBxsPT+Xs1D9ajzvbv7
         +KBOUYj5L7XexozjN46Ll2LZPa0oYlrd6oRwiyCdc+cGdrZOCI+6UIRqlQbO/un5veGo
         NcpKH+oJofGpNtYMT9vX5rzBsOkjWKWj89qZ3lVeraISjeW5uuMO+1QqkRBZ1KUQKwLd
         fWg5hrThxMWxnVF+dsfi4gHTOAQig0Fzqq0Ik9DAefzcTygqmK+NmCmI12K2rrk7ueC0
         pMSTRzj2JZ0xQSR5ANAjpdSN9MHssqtYOBGWvG0YT2kZmkmLf4Q8BAGGjBPkFWZ1ajhx
         yjtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :mime-version:from:in-reply-to:dkim-signature;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        fh=PcBbEIA2V0lHPiUw22V7tSOYS3Jlp/yf1yWXMTMuJcA=;
        b=H8fNp0rLHBnxkcVEU2i6rCK9nH93V1r3gSlH+xrAaTpXJpZ7MdoKmcArPyGUE1KNWh
         bAbY6x8mE1mxrcmqwTsDkQB6GHpuYs8LGORrKyiFGAvLoQf9MnjlS6U61P2XAkh0GBjB
         BmYECEzMOmT196IbKVoKgpTTT86oRnEDyl6OdX9PPMMcedyeEuwrbY0MjDdf0RZ6oS8x
         T1W0aWTbhbvaF0KNhf7oKL1ORhtgl6Q/QMVvUSF5RZG2ahG/sYDsG4WV7nxR4iH+Qreg
         Bmw7yAlRYM387ZqZnXE5Kp9Lc9YNqnoIr9sWsvmmXWbj9lNkM694AcB76Gm98LjyFCEr
         2+rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798512541; x=1799117341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:from:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        b=BOuoPqIl654ZnhhXCsQn+LCj+MhGfoLC4WCVr6XDYeFbZlwx0xiowfajCngIANLVb4
         FUu2/gVuOmy46LlyIFXwbJ44g0DOmNYOSIY99b6wgz1Y5CmTXEF/Fva5K/rXGy9M8HEg
         zQq5M3waZUq2kJFeMQvjbcfHyOj6JzYjq0rKUGYzviICCS0FRr107NG40fABcitGdNgl
         S6ba2fIIPc6ONrt6qoNaUZLjhypXLLMjQ0BUnt4MLtg94fVrM7iYGnXJyYz1lhvav20F
         W02GFWqIJoMnmKRZXZbHM7DaKLdXeVFpJ+jEda0fvBMkD8npD8bFH0uaigUr3oQeP37r
         pGGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512541; x=1799117341;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:from:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        b=MJ+Ih0TNOVBf64TyWee83gRDtPwHyNuCckp1DbaCJvnXQqL9qwkpLAZFrkjcaWJr3f
         2FkbcUzqnOy5OtRP/n5yvBYDbazZbpeU5p1KC25ZZC7GzJn0nhHOPtbRJK8y9znZ6fFq
         rkR9X/mq4srXACLLyZ8fYOCjtt+MJHJdf5IJNu1DFiEemiQmul0On1OwnJVK2CfgHn4s
         Tqk1cDvfSxqR+NyryQd9tuGvJk85bpliCzmYCNQ5vUlak+hqYcbJhzWBZi6YQGokib9W
         KHDM+9SzADo9TqW+ndq5qVj+m5OpvexTspZt5t2pY/aYIepp+0aLVF/Yx0X5qWNf5Gyt
         JVRg==
X-Gm-Message-State: AB4q+uGRK5NuA5rwKd0OLPXUuZfjXFREdzRDky/81IF5thv1q9F0BcYh
	TSPtNEEKaJwgbfYcPWqSE3Yx5T3eSv5Lw1qEz/DmH+uqPgLYPJ0EgwEtLXXQNLqm4kYecnlYivZ
	RPUCSXVc3xtJ5qbMQURkP3TidJZjFf+/dtI0Z6shosA==
X-Gm-Gg: AZFdTZcmLNcw/eEovV3WFKUWwtIUQqYTO9qSkSFec0A2PGNODf4FotsWUYNyPZ8ChD7
	2e/NhsmkHimxaFpyCnETBNJRYXolz8iScirTgkGRYdLYB47oY8r8E5URNy+fIjConhvREBSH44Y
	MEiyv6t5/FcyifIQkyCJGv3SOwvXc2Bb/ypd8813war+kM0VGtw0bBJGz/Mn4VYts1flE6vUOh1
	MOXLr6AaruIiPzx7GGC1tMYEd0DrHqg4q1oX0jAr2zn405qKimp5ZzeIbfpW357YByv3VUrsutP
	0NByxnczqJk1z/VxQSJJanWXHqDdEGl9prQQkg9LV74HA+Eze8fEj7lyFBa5fcb44m+9sANryh2
	TEoTc9W2g/enfTr6a0S9NHXb7BWogyxtIqup77rs23etEf6bEF1tbk9AeFRM=
X-Received: by 2002:a05:690c:a85c:20b0:8b8:d680:ffbe with SMTP id
 00721157ae682-8b919399903mr43621647b3.68.1798512540930; Mon, 28 Dec 2026
 18:49:00 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:48:58 +0000
In-Reply-To: <20261228192412.GJ2550@sol>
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
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
 <20261228184053.GG2550@sol> <20261228185941.GH2550@sol> <20261228192412.GJ2550@sol>
Date: Tue, 29 Dec 2026 02:48:58 +0000
X-Gm-Features: Aa3M54rIQj4gguLLRIC9fOCTw5dRJHhSIVqSBFQ39_vl6A5SBNtbFw-0GlddaZw
Message-ID: <CACnXVnc6VkKjKYSsR=rB==dqgiYWhzMr60MjwZf2Nu32PiCsog@mail.gmail.com>
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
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

> Looks like this is already being worked on at
> https://lore.kernel.org/linux-riscv/20251210-profiles-v1-0-315a6ff2ca5a@g=
mail.com/
> See patches 6 and 10 in particular.
>
> Please help with that. =C2=A0It is not worth considering temporary
> workarounds.

Thanks for your advice and pointing me to Charlie's series.
I missed it when preparing this RFC.

I agree that enabling Zbb in -march is a better approach. The
benefits would extend well beyond the crypto code.

Regards,
Zhanpeng
