Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476483;
	b=kGbXrJiy4mEyxspX/4M8/LJy9PT2SDa/MSlmcOMkfFdhmg5CQvYjM2+qLyzRDYqJ77HT
	 Iv1O79QN1GLpP9Kc80moXRXHmub2/K9kSgm5VJtmG8yXY0+k0vJQF1yVo97TrSc/gbN/P
	 IERoEhBZTzWf4jIQhRezOIPRI495SQrsjCMIP/Rx5X3jVlHamU5ZE7aUy/PP/+B0uNOzY
	 JnN18GOdAUcgfumXAmwnRUM00Wptsv3nthgMhjqlyTaXtozx2C6ImjZDXsyHIJmPL2kdy
	 CUan7o0I+/oI5WjSfdMuIe4K/fpDPWblS+AO3kBkaLCFQzA0+obzz7/GQVgXPoAjykQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476483;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/yhCBhVaFq9JwVGYgqg9zXs/OERAPsgpr14z5Eokr+g=;
	b=mwYt9WHHyz+AcGGxjpkGtSNKPc5xRXEsdXBH73DFh/deUbMuc5j17qwzbEDLShSSgzU/
	 VEuSglFCkj5FRWHd7O5V2+k8nfJocgVEXJ3VMt5NmYBoDLfgJbKTFD72zLK6x93vM/1cL
	 C7XjHy33uVYPFCxgdfaGUG4Ide4iqkIwTVq0J/xa80pKntYhmwCRBlJ4nwtGOQ6HEvL8W
	 vNNdGZc6uqYRT2Rx5eb347ZxB+nhCKj0CBkCTaHk0viHW2gCzVw1sx2l+YIN9y8XLc30D
	 19Q+ryp76pNCj63bR188tWfNNAtTs9tY7QULszPn05A60ZLhZiP6hcOChFUP6XZ7xDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=ByB8l3Qq;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE62C606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 16:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE62C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=ByB8l3Qq
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so2578397b3a.2
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 08:48:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476482; x=1799081282;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/yhCBhVaFq9JwVGYgqg9zXs/OERAPsgpr14z5Eokr+g=;
        b=otbRmVAX//7Y9huka3X2mQ3W68i7XD4PH3CWwe78bAWhqHbNNgLWNNUuIMYGrPfACh
         TC4t8RyV9LeBB4J+T7vomu2FpBFv0JAaRrciSoSHw454GlQ4dwg82np37izi/jWvKPRu
         pd5/u14KpUQiUlGbaEJRGP6+kaIg+h/o8ADT6/yFQ4rNQQba10x80NAm8z5TR9w4hU/n
         Q/voJY0Jy+00UEZU96ZQtlnTJ/7cYVO/ufIRurLAc8fN9Ta9P7Vl9BLAF0OJnS1Gd07v
         +yOsXRTV42cCV3HSNshZRnN+D9GdX6tK3Yqgq18j15mW8biDJ+Z4xucc30Ca1ne9Ghik
         DMyw==
X-Forwarded-Encrypted: i=1; AL+hErHugiscFdsyixFD2KaykuPbwU8fKnJYFDOJjyuldMdBvIUpBYdlbxIQJvQvPbSyU571EJuTNTjizZsada8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmZUS0BZCqJ20zOhrm0H6qWNfH0XblA6Kd3hKj2BT2Jxm5mxeP
	qowTBIzUR621CSpx91H5YENLbCNlKpopLGSpif76IcESySE3X8FPD3+NkrhnCwdOSc4phCVWZ5Y
	9HBR30c6Hs9Nds+SBPAYevVecu+WhLZpFKYNKsunkdHlQQsw=
X-Gm-Gg: AZFdTZfoQhFI3qgKvK1k7Cz/jfMEqY5geACz5Jh8nvCSUYe7C1O/ekpW22cqq41FRzi
	zB9x8+m4vyoKlcl3giRjADCnIgHghAy+l2dXsBe7m7Oa+mbwttIqz1O21RUp7+IRbTjDGkZliOv
	UqNYDRVLZr/I49cXCpp8qcPiTEYo79u258QaS7cMOBwZf+Np/6+NZ6hkkTdgZiIX02VOHV/AYJf
	eVUnwykHYkNV/jitHQzvCjWUewtGpZgx9W0dxAT0WTovPlMAxUHVnuU7+YPtIBA6PJ/0s+pdCAF
	b5BCFYr833zcNo0UUhNO2AWaZziexSdlEr5ZB9Y7NyfbpnQKKyDBmQRPXtgctnXWlFnT6z8XVGk
	Wv+i2SqAZYCWm
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr16096227a91.53.1798476481775;
        Mon, 28 Dec 2026 08:48:01 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b090ce67sm18420361a91.1.2026.12.28.08.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:48:01 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105;
	t=1798476477;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/yhCBhVaFq9JwVGYgqg9zXs/OERAPsgpr14z5Eokr+g=;
	b=ByB8l3Qq6BH+i1Q+3HWC51OususVbAV6VhO3IKiLuJ/RgtIWb0AMFXDEgs4eWmWKVdQV0h
	pp2pHGUkataP1X97RyLOKn+ayzsQuvDRrzWS+reHRC7O49KKJkt0WrbLJ/mS3LsJVned7I
	zblfLXq7awuRudcd/tHhgdxQu++Z1ik=
Received: 
	by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id fa18c0e0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 28 Dec 2026 16:47:57 +0000 (UTC)
Date: Mon, 28 Dec 2026 17:47:55 +0100
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH crypto 0/3] crypto: x86 - faster GHASH
Message-ID: <azKSu4edRnlUhF71@zx2c4.com>
References: <20261227233104.250660-1-Jason@zx2c4.com>
 <20261228011804.GA13437@sol>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228011804.GA13437@sol>

Hi Eric,

On Sun, Dec 27, 2026 at 05:18:04PM -0800, Eric Biggers wrote:
> Looks like you need to rebase.  I already did the first two and a lot
> more too.

Oh zoinks, sorry. Don't know how I forgot to do this.

> The processing of partial blocks at the end could use some more work,
> though in AES-GCM / AES-GMAC it's partially optimized already.

I'll rebase that last patch and see.

> I assume you really meant something like "AES128(key[0:16],
> GHASH(key[16:32], pad(message)))", which is a nonstandard construction.
> If you have a nonce available it would be better to just use the
> standard AES-GMAC which is a special case of AES-GCM.

Sort of unusual maybe, but also seems to be a very well understand
trick, proofs written, etc. The 12-byte aes-gcm nonce isn't suitable for
my purposes, and anyway, I don't have a super good place to put it.
AES-CMAC could work but is a lot slower. In anycase, the use case here
isn't exactly cryptographic in nature. It's an anti-DoS networking
trick, and hence very heuristic, rather than something that needs real
crypto. It certainly falls outside of the typical "security analysis"
purview. But I do need it to be as fast as possible. So I'm inclined to
make the simplest thing out of what we already have available. Polyval
would be faster, of course, but I don't want to rely on that being
around, whereas ghash and aes will necessarily be there.

Jason
