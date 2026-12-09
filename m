Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782507;
	b=oeFS9FLgjuExA2rCHsrGuR6MoaXHYeqoSigZOT71NsfUnYNJDic8/m0YNodB4anMKeMF
	 ZkdQqjg9pruwCK26MgDCbnW7ulhNHJjWYjOPjDzrr+B0FLYyeG7xu2Hrd7edvzmqcffuu
	 fEYQLRbVTxwx088laI3cqCqkOzlnSVZHYKbbyeQgIexq2pZaCU76jkTG8+unHQykzYUUA
	 n6ao8NvTXj+JjlwpfsC71Jpgz4Dxa3abTE6c2fFPr2Y+mUOFoGe3yXg71OiXOQMn9YMKy
	 JnKeuofWmJWBpe14Gs2iTzr0alhuHslCkd4hzAopG/+YenqxrVUGmLw/7VGvKvkOFxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dEioqc/Yo7BC2cySFpW8qdKnWHOttnM8Vzq0BHNPZC4=;
	b=pHxCKrw5+KIhRMvlS7gCKMcY6feF+jFyb8Kq3zdkClOjA9V1zIp2wcA56YUdQvcIhIiL
	 eGYnQTd1x9U1pU1BOTkhwHM+5eH7UIY5qrJwbp6NVLoRQ8FtlSgZz1QJC/KT17+xx3w7/
	 I4mKkSLqkZwfxrr96WFbxsZ0SigQqTTqGbPv3gJnrMb1p+KwJ79Qu7w5gX1YXwz3rY8Cf
	 19I486fPRXxxzUGncaRsKQXorqNpDYIA6m4S+UzpJfdWtAKt8W9wlK6woZXQOg3Tu/20o
	 yRPPVPDCJuBipUaBwR5sSVYGiIUeaXqFjmEOGpTmIwKa/qU80tkf+jYbpP+2aBhwHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2c3qqhv;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51797606A320
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 02:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51797606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2c3qqhv
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so642315c88.0
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 18:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782506; x=1797387306; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEioqc/Yo7BC2cySFpW8qdKnWHOttnM8Vzq0BHNPZC4=;
        b=A2c3qqhv7YcKi2UvcaWe0drjVfu+RIt40/DcsRknmVyOWuFskYIpPr1argNA4TLPmW
         FkEmpkw8/zuHBqkZ/hRSp2CyXvCkuU8RJU7ZZfizwO9k22hxHMPG3U3fpOAI71051585
         zDulPGbkCXB5GWHil/T0m9F6TWt1vfOQUcd060/x0qBAEMy28/n7Nl9yKdYHAB6tbi45
         FiYrjDOsHBJmh1H6xe+bzctxz0JfRGDsWSXgAgftAuNvcpttF1lpYf/PUzVHQY2knsvz
         XmKo9AupNaFlzI9NowKRl8seFFQF+poemmxmIb7ip1SfgoNQAh4MWVXhZiMXd+PiUyT5
         t07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782506; x=1797387306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEioqc/Yo7BC2cySFpW8qdKnWHOttnM8Vzq0BHNPZC4=;
        b=N+KM9ucRij4c0b8A+fDyqsuADhGQt8sY4Zdhlwh9d0ObOlLgE742vSMHf+IUefLfF9
         iyt76+YeuJbTQTsqKN723m7NOoXIn6P+v3+QZpQHB0C+d4W9pX3H/sWyWh2yALh9mKSi
         4olmFqgSfmHJtXig8XTzkE8bP3QjUcUxty/gdrHLXUFOBhQ6E6QiO/BjztbPcAHrtPKa
         8GRyFv6acgOcDlJ6+ny0Kxl1ogc1pvrjJ6hGm+JNTgf8d0vp7VJSkZfxsjd5IgCpNGkH
         zmAwWVP6/zsaEYJ+YZggGONse6PBpAGjOrE5Wpe5KXzxndLw8ovyMCwoLw1n2DwC3xLv
         QC6w==
X-Forwarded-Encrypted: i=1; AL+hErFLqwA11UucRriZ57GOp/zwFHR/2bPq2ALkYkt/5orrN72oQsB5rCGv8Fnpkvb5cYp+QDuX4rmFuwoOaN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tqoKst+mRCPNTMnyICyRpUflRocS994CzTSd3LN10uCwE8lIJ
	MNQIabwlTci4q+zq33rIMz/ooFAPzCWjYlXzWfBFoOesMECsnajZ0wfw
X-Gm-Gg: AZFdTZf+IKtJQIRZ/ACXNB6DrKv1ylEAikWRfkD5Bgjjod+ZgG01w5jFN5Cig4fKj6J
	aeU0ic60n7gpn2Jif+BUSZNv4xcFxdcMm13FzTEtHRo/2NX8+6/1kw8MxibXcvoJhh2atNl2U6q
	8nBwvc0uh+Kmow9gbT5dW3K2ktq+vDONcDoprz02ghUByIJvEO16jAchcvnUC6bFQoNCPA/h5d8
	dpX7KOW93UvbU/6SUBgcmKyUW93RU8zkNHktfiksmtUk9PRauPWW1xd3aAgPbf3hhXeq9JpWorj
	KgbTFanoc9vh4s5BHC7IhFe42KEohkxu/PwEFFeiRN8AEjpwHZOtrWlwsL0CM8ZJEU2hYst7Z1u
	s+F1BGKuysHqOIMUd1Rtohe4BFrrbQLt+WealVRvCInhOHgF0fO4EwpfEW0PRnRmTIYt8YVdflZ
	ReeeB2i2AxuyClN4cSKCcwVU+zlDTdEtx6xE078cxbVpkWuNzhsa2kVuK/gDY5WPfOFX1JdL3Yk
	TQ0VvS+B9rciCYMluUBWsegtrGD/XXu8dT8qWISmvBqtudp6a1J/al3avxox47IZ79mu4f+6+f0
	6uNiW8+du91VaaWgq6uXpT9vxoEaC3w=
X-Received: by 2002:a05:701b:4292:10b0:1b5:1ee6:b6a1 with SMTP id a92af1059eb24-1b5fe89e74fmr941854c88.38.1796782506244;
        Tue, 08 Dec 2026 18:15:06 -0800 (PST)
Received: from kernel ([45.251.35.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm2822976c88.11.2026.12.08.18.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:15:05 -0800 (PST)
Date: Wed, 9 Dec 2026 07:45:00 +0530
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: herbert@gondor.apana.org.au, davem@davemloft.net,
	linux-crypto@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: cryptd - fix cryptd_aead_queued() return value
Message-ID: <axi5pAW4A8eJufja@kernel>
References: <20261207065540.16376-1-raizudeen.kerneldev@gmail.com>
 <20261207200822.GC1010416@google.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207200822.GC1010416@google.com>

On Mon, Dec 07, 2026 at 08:08:22PM +0000, Eric Biggers wrote:
> On Mon, Dec 07, 2026 at 12:25:40PM +0530, Mohamad Raizudeen wrote:
> > cryptd_aead_queued() subtracts 1 from the refcount to account for the
> > caller's reference. If the refcount is zero, this causes an underflow
> > and the function incorrectly returns true.
> > 
> > Fix this by removing subtraction and checking whether the refcount is
> > greater than 1. This make sure the function returns the correct result,
> > even when the refcount is zero.
> > 
> > Fixes: 81760ea6a95a ("crypto: cryptd - Add helpers to check whether a tfm is queued")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
> > ---
> >  crypto/cryptd.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/crypto/cryptd.c b/crypto/cryptd.c
> > index d8dbf07ab426..fe03376916ac 100644
> > --- a/crypto/cryptd.c
> > +++ b/crypto/cryptd.c
> > @@ -974,7 +974,7 @@ bool cryptd_aead_queued(struct cryptd_aead *tfm)
> >  {
> >  	struct cryptd_aead_ctx *ctx = crypto_aead_ctx(&tfm->base);
> >  
> > -	return refcount_read(&ctx->refcnt) - 1;
> > +	return refcount_read(&ctx->refcnt) > 1;
> >  }
> >  EXPORT_SYMBOL_GPL(cryptd_aead_queued);
> 
> This is no longer used and is being deleted:
> https://lore.kernel.org/linux-crypto/20261203080333.145409-3-ebiggers@kernel.org/
> 
> Also as pointed out by Sashiko, even if this were still used, this
> didn't really fix anything.
>
> - Eric

Yes, now I understood. Thanks for the pointer. Since these functions are
being removed by your series, I am withdrawing this patch and I
apologise for sending this patch without checking the changes in this
file.

Thanks,
Mohamad Raizudeen
