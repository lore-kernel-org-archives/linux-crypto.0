Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296542;
	b=cDLHJCxPSL0y1iCN26PMoEMWIubTydYCBFUIeMsYvjHepRwC/Sajis6xdmFi1tkNraw4
	 ZZqz+m4StItMidJUX+AwIjEfB2s72ngnc3MTjus9qzbB7pCeSSB0oBIA0parvuZhkR6XU
	 sMnsZ2KrEVZwrgqcq4YfLXopumTDKLYY50FTWlQ7BmY+0JhCQTM5culiwp7q8wbYakPBT
	 WjcdVPtAVyKVORh49ERfWZGywDoGePLXAjzIEqmvtiljXZbbqf7aZVqNc1GYaJIfPrWWp
	 E2gWfg4+BpUDUUCooXusjGbnFSTRXKZ+XnO92RqnY2WdIQzlZ16F0yxNT3/0FL36tNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
	b=f5sF1aZzx4nC13FmYEVGGfda9zgo+hbbSE2mghMFgudcCC853N7kZBUEtoIOKDuXOeNK
	 mMqUUfdBZ6zzfdBlvpSXMioWsO0Ml7APm9PxSXSRX0lIGnPEro2qVV8AI8FE8DWPkRaLz
	 Lh1fuYmuQwqGVvZy60KARuMilIGKNnnejW8nCkOzjtvvCcISaCPLAUTYSK7FuUDDwyrMJ
	 HbC733aUkxnt8egNNgKb7wZqptG0WCRNQ/GBzgecClV/Hewm4sfHGIrQ4jBSu4jKxnlsY
	 WgfxS/+9Z6ShxaCgukpd8TwwK78gL1dM+pX6if/yz1wk+RYJQuJsM3pmYv/Xzca6Oow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADC9606A68C
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 11:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADC9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae3b5b1027so12027861fa.2
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 03:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796296540; cv=none;
        d=google.com; s=arc-20260327;
        b=ZGMW/wH0WFZ+XRCCuUU4Fb/qVVG6X5dxoCreL5YSkd7mZmanfZaGUX2CA6BWnPtZut
         WoZ7EPDuTx8TAxkg3M2zG64GTsTZMfg6tcjnMkax4mbrpytStzikHTJC554JlwC1CpE3
         e7h4ed4YZDG8Cl2ZbXlGQ8tgc5FtsWDylT/YE2x6L3qqPAnjVwCOdDXOQMzFmYYyll6M
         pz08v79EsKNg6b/uV68oynY+NDFubacnlUJ3RZ8ivaWJ2q3fA5uh9SUP0gkdvXC0sUUJ
         bw5jHg3bUO3oipWnEH8E5BTxAmQDfoItYYoHb4u9wLVGPRJeCKaaRTXzLZRbwAfWOzmV
         FYag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        fh=BY1yI5mmEHDX8LzSGx1owQXIhZ0s5Ux4OSs4ogVyyxk=;
        b=EKp1lT/2b2V5Rvz/W6nEQXmzWCZOfg9y6I94ROCrAoYmEDcgn7e4EW2iDItpRBWSzB
         rDGd3p+gBb6Gs4jL2s0YnQp/pSJtCo/OgLemh0V3XpQhifzdd2NIysakZ0iPngNxmXeZ
         qV4kCrE0kASW4PKxX6s1LR3TEajQOO1KhT0U2UAEUZiixqKeJWKchg9R9Xf1wu5LcBwe
         VVbzTDadrUqQ3OjgtJdWDw1RUBhTziZvFlbQ/PMV+6dGMQuU9Lo3dup37y06QA+1EVAi
         lFRcYnJMfC6WFAMLzO3EphvXiM4qbCyUgUdHgPEZlBY4ZEOTkiaOpUenndmBovHPKSeO
         FocA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296540; x=1796901340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=pELKH6ZsRLMaihk+znibkNsdCNC0umGqMYtLP7rDvsH3W//zGEtmxR6Z1k337MZ3iw
         9XcpNpuGoXlIql+K6p0RwqS4rmIIPis2UEX3pzAF7qYPKqk1e7Tq968d9e9PC37y9Hz7
         5dlmdxbb0TylbVHjljCp9DPb9uQrzfPiMzCwZndWhtGL9hYwYEc2MaGhTpRBQc0jzZB5
         xK56GTFf7VjEWfAkE0AhH1XS3Ha31PE9/t5PgSnYuuVy5cf8bn9qx1ZfJLcrK16mfFyb
         iNcwX19/feVX6tehR2Nqu3zpuitw3SSllQ31K5DCKX9aRE1V80VJC3cdN42a8uiQSALo
         Cfzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296540; x=1796901340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=pTf6mSeININvR/QpNjWHkMxnRDTVxJYXomFTDjG5I0oOp4Gh+G+In0+v2LKi/1LPBK
         z7wNcorhOUoy6EnXb9577ve3H3MIRrWTFC7wqIET9TKzcDHc2bzLNBIgeS2St4FGIYqb
         HcdYBg177hY4Qyy/pcGcNboV10bKssO3bBqSm8HkTqmwUDmcGH2htTSnTeh2uF97f2g+
         mdpyXmZ2X0HmHV8s7qQGABiKvw1+OECPtsvJD+bj5KB2L/6ZlYzK3gYeIQBXmXmU2cvR
         wGaPTTGv2+yIFRuUzJYzD0RgWtB9sazygjn5eanRMAcB1JqJF5AMcditD5b9hLVe1Tmj
         LtQg==
X-Forwarded-Encrypted: i=1; AL+hErHRNMeSqKqPXkw/sqxFHiI8Uh2ygEXX4/M8drxb6KZqiAGnji1KjEb4jdNNEjWStkQyt4LpZaQo1CdKs0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z83AP8ANOVdAhVbmkqItOuESPJLSMXO380Slys6as7wMez4oo8l
	OtS0ei2B2jKCdu6L7APelzQP+07d8dKWCP8J1ziYxBdBaNTGNiVGqatnw2OPzJDJ7awME/ZWkEH
	oKHiVQjmAT9uOANysXnMZrD0RQ6IPpyQ=
X-Gm-Gg: AZFdTZdRCiTaNN7Ir8rZWko4kL2POWH8dfFmG9qWrjEUH5lTE/xu7ZeNwyG5bKZIKT/
	unvpeuT/vgy2FIuBMmBVsMNLoxE1ASKz0ECWCpscyNw4GqdwOFUOt95vTNFlSm8SnObHCp2iCPq
	DwjX+noVx4mTF7ZHF0a12SacXVYF6zsDKfPEYKg0KJUWVHimrJtBS2YubBYcgwDltD6Z947HRLY
	wwnOZJXhwsV38SnwNFP17GEPJBzh9KGXU8HF9iH3J1BqjJh+8ThFuHgQ1bskfKo0l66E2j2X1im
	yYFteuRv/NiftffSqhMrOuIZxO6chB5XJr7uB6YW+mSn6vXTkKBeNUdRw7WmhTdjp9G0BMkK5Dv
	2BqkRno+IiXtSq35dwADG9tHINu81JIfAa9SdFIW0rJRPxDvSilOSMaSueHxqjtTP4pJNDkvqJG
	ZtoccPwcP2DCCJeljZlu4H+vq/2y+7ZjXFLi5LNLcKCrH/VPW0E1gLT9fLF0qjYoNP5bCfgYu/e
	HRmr8d3/nESvi0uZJRf5lu+9lnBXIKLGSvrXMKcBYH9fUJqDW1gsCx3y5TVVm0X8w5i/iqx
X-Received: by 2002:a05:6512:3d1e:b0:5c1:57b9:90b2 with SMTP id
 2adb3069b0e04-5c37b103562mr593420e87.1.1796296540287; Thu, 03 Dec 2026
 03:15:40 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260518130157.362555-1-stijn@linux-ipv6.be>
In-Reply-To: <20260518130157.362555-1-stijn@linux-ipv6.be>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:15:28 +0100
X-Gm-Features: Aa3M54o1BgW3b_SWqSKyFJUpP03mJhKGNsgUtnKcUFd0dpDwhy-HrkIq_CQMpT4
Message-ID: <CANiq72m8318m+hfAQYby-SpWRHfCK=Es-Mu=_n3PrvR-jTJ3bg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bindgen: disable GCC latent entropy plugin
To: stijn@linux-ipv6.be, Kees Cook <kees@kernel.org>, Emese Revfy <re.emese@gmail.com>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, "Theodore Ts'o" <tytso@mit.edu>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, 
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, May 18, 2026 at 3:02=E2=80=AFPM <stijn@linux-ipv6.be> wrote:
>
> When CONFIG_GCC_PLUGIN_LATENT_ENTROPY and CONFIG_RUST are enabled, rust
> bindgen fails due to latent_entropy being undeclared:
>
>   BINDGEN rust/bindings/bindings_generated.rs
> ./include/linux/random.h:24:39: error: use of undeclared identifier 'late=
nt_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
> Unable to generate bindings: clang diagnosed error: ./include/linux/rando=
m.h:24:39: error: use of undeclared identifier 'latent_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
>
> Fix this by adding DISABLE_LATENT_ENTROPY_PLUGIN to
> bindgen_extra_c_flags.
>
> Fixes: f1385dc670fe ("init/Kconfig: Only block on RANDSTRUCT for RUST")
> Signed-off-by: Stijn Tintel <stijn@linux-ipv6.be>

Applied to `rust-next` -- thanks!

    [ Made author match the Signed-off-by one. - Miguel ]

Some months have passed, and I didn't hear complaints (or anything,
really) about this one from the Cc's I did in v1. Taking a look again,
it seems like we can't really break something else with this, but I am
Cc'ing again here a few more folks just in case they don't want this.

Please shout if needed.

Cheers,
Miguel
