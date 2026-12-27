Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407377;
	b=mHDqiH9jx/263x+dH2ehLfse8R60dcBXJIyWLiJGp9qimcNASj+02NrHqnVko4tQjWum
	 ozHipHQvRbMczhBWiwQnN3meFVdX7iZq69uR/wwA5px+96AKYF4zTufk60EJRsBruiBBx
	 VOtI47xZ+zQL7FP13IOczjaaV7TXx3NowPZZHE+SVCFJyesEJZWWanYpziKD+AgiCfTz+
	 KO+S4TcSyMBZ3EWSBiQZK6px8qhf6PcB23Nr9GlnNFMUO0DbJKlgaXXDr05cCnJuy4hcn
	 HZ4mfTSQb5TQcmlgUo8EM13CqSHvTKl+JKEmtH9K0dJtqch9kBC3KFx9i6IdbdkPR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407377;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=du+d4DF+ttKNKXJndz2lehA8ZNPHbDSDoxJ7b6LqENI=;
	b=KOTllh3nf6GuS060DHmekagQcj59NOCiUzfx8jP117xnmaAF9o6vfbe3LXsDSWmg46O9
	 X3i00x+nXYzqmlrgLSetYK2KRBfRafqXBrX0YYLmVenimuJccXyLtLX1ggFXPU7LpdvQQ
	 MmGd9d0OUNolUgG2ceN1Dv+DjX5Zm2+i5H91T5hCGkjtMjp8MOT1Qh8Dl+t6c2p4Tvdoh
	 1ur0/Eb9JlJgYLahi0HWsM8hRxQKty5D+QusDu6yB5oEpdsAHXWNxZopUGyTDCYw6+mj6
	 TXRoHhRP7tqGo6lvkFPVN8mTj4dlBszKhbeZfatMr1ZUbhvAhsV2C0XPXp1FhJENGow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584AB606A32C
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 21:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584AB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86579a5c818so3362827a34.2
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 13:36:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798407375; x=1799012175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=du+d4DF+ttKNKXJndz2lehA8ZNPHbDSDoxJ7b6LqENI=;
        b=H2r3a50pK/rdYfQuc6+6xHnzSGbbLkhrSiWvEclAySuDVcnNLp8a3qpLbQ8LuBztYp
         r6Hb4n8fsXKizCLAX4BhNhTy54znYIMeWD75KgJXPa3nNEDfNtaSm09cbJlVC2HFhnAx
         3OuOMVtH1lYdnPwzbLBLqq1AjtGTNRVWsv5iQvwxzurIm0oalmUBMGEmrdVYrTeb/cUs
         IZ0jcmIQj8do1L9qYo6I6HzWlsf31P6GbXBA8V94kWucygZLAr62GJYvxpJTqyJViLfo
         cxucB+7agsOqa+VsdKxw19s4sk3j+30/9eiihowqx2Ack1FX8WPGMmMwPAqeS/IYzvfD
         ONsA==
X-Forwarded-Encrypted: i=1; AL+hErEu0XrE/E4/Sujpl0yDZsbXtfeUmXhTDVZtNqizneUcZpi3RTJaxlOyp+KyHdvFgNyeG52fcdri7zf90ME=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7EujFumHHFPYiWRo8Z1REEzZe2lRzOs+QktH4WJRmTYDTt3Xa
	DTEzkH02WDQsbKmSa/joKwVPKY4DjNHEGKJ7rd52Kp6U7xc5T+TsbZXwqPpiXPRZXygIaw==
X-Gm-Gg: AZFdTZfA866WX2xK56o6OcR1Cbj23G6Zwkq8QVMTt4f4YmP/eFtjyL5Yby7dUULFIEU
	07QsM5MEckjpXx2dT9JulSy98rHv2p8XjRngxHpboNtneKhqKs3E1t+uDApX7OmIqWD/slT9xBm
	Q6rzoGJ0XQqvuy6dNbPXIJ4FBm5rErz8zagkJ9GylCq4lUhod7ALawi7S50gIr8NPjFPuw30fb1
	6dxat6HBhJFf7cSOBhBdIRRRvXrRbqKiAsVCoMXFziPtumMd7zEMna2uHQ6tjbxEJK0x4UaK7qU
	5mn3U1cKGHjuyCXthze4n9O+Z16Wcf4F2d/KM9nTm6xJOez6C7Pp3bOXhfSjuhxwENh0pLNmNb+
	/0vc4qLjLZTMD/ffWfUM7+FfUTyDTao5APfLOshWKhar0IyJjzn8ebVuY8hqDtprhUBQm2TjrcH
	LYb/JUNZ+xNGfIcrBMLlpWZhLjuJVB0J7Dvjqh3+2tylBh/Oo3vAVOmg7HR9P8YZAQhD72EAN9K
	2stS79EJUudoG26vObDXDTW5UQytswdazsDkDthurDOW9GATO9Pl1bmgTT3lpEzwJaDp96I+Xut
	pcPLafim2VZrXiw+PA09jvBuUFqKMNTfziPse3eNNsgwvmnzDAr2Bhy4cqNdLhmkfmVbZ2MmP0+
	Dj4ku6A==
X-Received: by 2002:a05:6809:9cd:10b0:592:424b:f482 with SMTP id 5614622812f47-592424bf86cmr2228794b6e.66.1798407375400;
        Sun, 27 Dec 2026 13:36:15 -0800 (PST)
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com. [209.85.161.45])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad346sm18745582b6e.6.2026.12.27.13.36.15
        for <linux-crypto@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:36:15 -0800 (PST)
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71dfc4d5104so2809458eaf.1
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 13:36:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH/cZOsChfpm2iUVzTGMJXQyDNr9ko+iDGMtKDcY2RbAm9D9cK1IkkWPs6tJhqxetGP4xpuXSYd4giXz8A=@vger.kernel.org
X-Received: by 2002:a05:6820:f014:b0:732:2911:9747 with SMTP id
 006d021491bc7-73ac78c34e0mr14422352eaf.64.1798407374824; Sun, 27 Dec 2026
 13:36:14 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226132834.3387637-1-rc4d5a@protonmail.com>
In-Reply-To: <20261226132834.3387637-1-rc4d5a@protonmail.com>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:36:02 +0000
X-Gmail-Original-Message-ID: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
X-Gm-Features: Aa3M54qZRpGJp04stqJVJl3jDU2G78O0LD6dIFh_EEC3i00jQf7bESj_rO-_ag4
Message-ID: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 1:29=E2=80=AFPM Ryan Prinz <rc4d5a@protonmail.com> =
wrote:
>
> pkcs7_get_digest() hands callers the digest of a message's content.
> Its only in-tree caller, ima_collect_modsig(), checks module hashes
> against the binary blacklist with it.
>
> Since f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
> digestion it wants itself"), ->m holds the data to be verified for
> signature algorithms that digest the data themselves, such as ML-DSA,
> rather than a content digest: the raw content when the message has no
> authenticatedAttrs, or the re-tagged signedAttrs blob when it does.
> pkcs7_get_digest() consequently returns -EINVAL in the former case
> ("No digest available") and the signedAttrs blob in the latter, which
> is not a digest of the content.
>
> With authenticatedAttrs, pkcs7_digest() has already verified the
> messageDigest attribute against the digest it computed over the
> content, so return the attribute value in that case: it is the content
> digest under the signer's digest algorithm.  Without authenticatedAttrs
> there is no content digest, and -EINVAL is still returned as before.
>
> For algorithms that don't take the data directly, the exported digest
> is unchanged.
>
> Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digest=
ion it wants itself")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>

Besides nits below
Reviewed-by: Ignat Korchagin <ignat@linux.win>

> ---
> v4:
>  - Resending unchanged together with a reworked patch 2/2.
>
> v3:
>  - Resending unchanged together with a reworked patch 2/2.
>
> v2:
>  - Resending unchanged together with a reworked patch 2/2.
>
> Verified dynamically in QEMU against the current tree with a
> detached ML-DSA-65 message signed by OpenSSL 3.6.5 with signedAttrs:
> pkcs7_get_digest() returned the 107-byte re-tagged signedAttrs blob
> under the signer's sha256 instead of the content's sha256.  With this
> change applied, it returns the 32-byte sha256 content digest instead.
> The certificate in the message verifies.

Instead of this description it would be better to include the bash
script with exact commands directly in the commit message or even
better - add a kernel selftest.

>
> AI Disclosure: An AI assistant was used to assist with the analysis
> and testing. I have verified the issue, the fix, and the test results
> myself and take responsibility for this contribution, per
> Documentation/process/coding-assistants.rst.

Many developers use AI assistants now, so this disclosure is unnecessary

>
>  crypto/asymmetric_keys/pkcs7_verify.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git i/crypto/asymmetric_keys/pkcs7_verify.c w/crypto/asymmetric_ke=
ys/pkcs7_verify.c
> index dc9b69478a52..1a44b70ed9d3 100644
> --- i/crypto/asymmetric_keys/pkcs7_verify.c
> +++ w/crypto/asymmetric_keys/pkcs7_verify.c
> @@ -156,8 +156,20 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, co=
nst u8 **buf, u32 *len,
>                                  * intermediate digest. */
>         }
>
> -       *buf =3D sinfo->sig->m;
> -       *len =3D sinfo->sig->m_size;
> +       /*
> +        * For a signature algorithm that digests the data itself (e.g.
> +        * ML-DSA), ->m holds the signed data rather than a digest of the
> +        * content.  With authenticatedAttrs, the content digest has alre=
ady
> +        * been checked against the messageDigest attribute, so return th=
at
> +        * instead of the signed data.
> +        */
> +       if (sinfo->sig->algo_takes_data && sinfo->msgdigest) {
> +               *buf =3D sinfo->msgdigest;
> +               *len =3D sinfo->msgdigest_len;
> +       } else {
> +               *buf =3D sinfo->sig->m;
> +               *len =3D sinfo->sig->m_size;
> +       }
>
>         i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
>                          sinfo->sig->hash_algo);
> --
> 2.51.2
>
