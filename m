Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413509;
	b=xbhqwGCgPNVoQXA4YqeTTkYQMxR/UrZGcuSOOp8t3gjxTUIMfORfGcQE8ybOby1Ycuta
	 pdVUB4JvfJS9km/lL97xQK7fQMMJ6II/JQT1Fvb9crWZkbmZhxxXmTMrm2fk3bibJ7r9p
	 pbb0/6g3NhnRb974RY5uWw4e7kGrYolqhHHSnnKELu84Ko1JFaSrTy0Ki+YctRBWO0yh7
	 9zY6jkGYC4YaQvn7pbdZhYKjVhOc9mvFAA0Tu7787K9fc1Hij9LO1mvgzAWqXbdVweXAL
	 yY43MsYpX8793jMhfCB5DSZaMBMO8RlGBH1P6kihqeM3ShpEMn2joHMJ/B8lQm1L9Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qxMAUG0BUQkHV/2PQgoeI0QjU4EJjFYajb2A2oBZKQI=;
	b=rO38rLQAKl4I+sHJ8rqnkdJhFMDb284TE4kO0XreBVNskRUx1ixAEBc+w/BelYtPM2mF
	 v9A8Fexo6pn0vdG/TS0z8/SggjhpVt1SjLOuC6nGY8mqIytXttJvp63mb39okAt91nMHd
	 Uh/0QSGTDP7S/KN3FzuI8jtoG8QvKAS779VIX1lSOlsM86+Srgt0NPjMD0bXp3LVcEDSp
	 Ub0I2/Ea7kVsR0goOTtSD8rCJa8wTksUSlq5LAPiUJst2c4H2Eh7wvZ7iCxxsfdvGmNO+
	 M+85Fy1Vu7yusa3JjxvQ8Q86JXXG/G4DYrOn8foaXAwQbspscGymuGmcT4pvm/xqdhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoPywPFg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191C4606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 09:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoPywPFg
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so414202241.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 01:31:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413508; cv=none;
        d=google.com; s=arc-20260327;
        b=nb0u9efZ3nw6ugBrFow0Gw8Sl9Lzh6MoMCrSOBfgeqorG7xQXEb/VjvEpLVBJopnqB
         V5CN22whLOgwnOZnKI1l1/M6uwQfVqZlmcJokL3zuUiEt3y9J5KQ8cb+pPLDqEhsqJUZ
         3AsgpYJd0KocNmolgImkrzjoSQb2l0Vfax+NqzAoAjeBN3Tfd0fjr5/AdFdergubpo6/
         RvzMkhw1Ablzbz2U/n3MHeqd5Ct8u1VT5+TNkICOnCvPCCjpblralckVgb12YOM2k2LB
         5a9qcOklbM5VGPy5wPZIHfvfdIXnURypJOqPa8mHsAfllAnrdgmtVXTCz6hGFjaxfCfN
         8FBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qxMAUG0BUQkHV/2PQgoeI0QjU4EJjFYajb2A2oBZKQI=;
        fh=87LCGUDoknCn9bKqZAv6raNwvnsyc1I3kC5uVCKql84=;
        b=B395M6bIqu5PoKX7nKpRY3995H/bSMnylPGccqcuEvfC7r1lUsveRK4RlrDaVV7XdZ
         GlW5zRFTN6l8seR2+fh+Dp2R17BjWYgkaznDX2NvryC2B+upibbCFa8AE0C+R8AKU61z
         TGaFuietaKfbww2bcbHZ2x+bHW/zLRFCtArgrPGIa4AengkWksHuMc6SF4PRkNCANDOe
         7a/6XecSMH/GuxTHabR0aVrHo/5bstWGvTrBVYfmza9Ty7yj8dMC31wBuxvPJ5qUzQ15
         +lo0pxIn8u0noZc9YneXFPDjEAJ9hBQDyDG3uf4eq2zFrVlttAEyVEhMYlyKBux63wDS
         gOTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413508; x=1798018308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qxMAUG0BUQkHV/2PQgoeI0QjU4EJjFYajb2A2oBZKQI=;
        b=zoPywPFgBoGABf5yRITK6oq4e68FVB+pHRkXtvQqZ77vHQvr3cuQn/WHj5Fjjmzi4J
         YDjSpG84+H9nc97BYeV705kAouAO5sCWcmUXN+Yf+J0k9NcUTcAA3uarfS3fkllQyygp
         98D2d86mGGp9MXskfDHxyBmFlg5Qse0NwZmftbDsfIGoZDGHLTIxoql/wk8CjLuc5TBs
         CaGDjGbOTnzgk26WeoyNT5Q8LRGX+iqOfJQUIUoz0HBhntPN1X5zIrb8NM8sU/AMHIHp
         IY/49CJNO0oR3zS3qFsJ8wi94GL4wAyanAJ4iIWFbovswsUj19kjIS2+WSr74vGgXdhe
         4YEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413508; x=1798018308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxMAUG0BUQkHV/2PQgoeI0QjU4EJjFYajb2A2oBZKQI=;
        b=cl9UxO6Z195s58Ba5fin5AUL1bI1MKSCDIeRaWl3C0z3hmMxFrt5u5sazH35P7AVaQ
         4g93hmeKDuN6fLPlntKTsMaM6H2ATvoGS1wEuB8T27aUkdb19IetwsrCaeS5eu8/aJ0T
         yMAEbIfaoHKAvCyfI9exuszjX09oEBAdnzH/yEj25o0rfMtOLyUJIVWbPW1gmzadygLK
         gnk6LhJxMgsdCTZiv5MpYKXmZGoe3+8A6La9bpocpeCGWPLQCNXEk8tE35qdb7cRm2Kj
         TS+sWzEmk0MuJeRCdYl6gNpI641EyvWKd31pqQcpKUdkuDewYZv+QJG8UDWtVGuG8CCm
         KzBQ==
X-Forwarded-Encrypted: i=1; AL+hErFjVIzjVZWKVLanfcPYbEH8puCSVv/E2uX2L21WESc1cs05K1Z+ebEwJJwlgf97vV3OFrrApN9ElJLSK54=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEhedr71udDmV+sqovUSEIxmtIgff6h7UKQ/AYkl/5xF5bMqeW
	vuBr39PxFFlqgc4A6CVJUsZYeUe/vJXNjMDwfaTZhLw1IO35K6YpKdvdf1NXdtU33RDxrN2c9um
	Bs84bm6WsI16d/9z4B1KVTsxgM2Qt8l0A0t1miLY=
X-Gm-Gg: AZFdTZcC/yKEfg97fsrw+uxR98uge8C1lDmL9A1f9KReH3kbgcveMkcDmpdR0Dasx2C
	K3H8SRjIqVdiV0PRh2jiEf0WaIgMDTBN1cfy9mRYoSiFKbTDwZRHGv0BDre5yFf2a6KRiE8zKCP
	XoHY6jGiBgUwL5Bu9h+k4No2QIslowR54MW3NZRLxCKUazeSm4SKV/v7mq1FV/zUXqPQ2vBMV0S
	IoDU2TzonCQ+IU2Naatr/rP5aqRtSLxgVc0TcasVPvlAfj3AbJ9NSaWpHUR1I5eQQvVZz0d6lxp
	Y7KpTH321Ych6XY+YKrCZvK8/LBmFeZ6cwN/4X6N8yDV51OdEHHoB4U7mMdgCusSyQ6fcOOLdwM
	6zImNKSpaerouyI6C1ZQZlJ9VAx9ba7EGFQGWm8xuLAe+zYRonNEam/0yFM7fG/ljQgvCiP6NKD
	YTiS1PTaRCvp1I9sXVtWizoN4W/K2hbXQHYj+tL2RZ2CNZd3FaPrgFkVtsUh/NQ5GiWdokzNzvf
	Xw=
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id
 ada2fe7eead31-7dbd2521ca5mr562551137.10.1797413508064; Wed, 16 Dec 2026
 01:31:48 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>
 <ayEVwgQM3XPN3Sjg@wunner.de>
In-Reply-To: <ayEVwgQM3XPN3Sjg@wunner.de>
From: =?UTF-8?Q?=C3=98rjan_K=2E_Albriktsen?= <orjan.albriktsen@gmail.com>
Date: Wed, 16 Dec 2026 10:31:37 +0100
X-Gm-Features: Aa3M54qrtezOqCAUFb4YLFcNuZTLFxkIGv79zZMzjzgY8O39X-hLiIwNVbRAHg4
Message-ID: <CABz-JeGvsrr6Xc8jopGY7Y9SZMxOLCyEGV8_4em0fY=_BHt6DA@mail.gmail.com>
Subject: Re: [BUG] X.509: Subject Key Identifier parsing assumes short-form
 DER length
To: Lukas Wunner <lukas@wunner.de>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	dhowells@redhat.com, ignat@linux.win
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lukas,

Thank you very much for investigating the report and preparing a patch.

I would be happy to test it against the original Lenovo Certificate_N9.

Before testing, I noticed the following line in asn1_decode_length():

    memcpy(&longform + sizeof(longform) - *llen, data + 2, *llen);

Since longform is a u32, would the pointer arithmetic here operate in
units of sizeof(u32) rather than bytes?

I wanted to clarify this before proceeding with an isolated kernel test.

I will keep you informed of the test results.

Thank you again for your time and assistance.

Kind regards,
=C3=98rjan K. Albriktsen

tir. 15. des. 2026 kl. 11:26 skrev Lukas Wunner <lukas@wunner.de>:
>
> On Tue, Dec 08, 2026 at 08:11:40PM +0100, =C3=98rjan K. Albriktsen wrote:
> > On a Lenovo Yoga Pro 7 14IMH9 (83E2), running Fedora Kinoite 45 with
> > kernel 7.3.8-300.fc45.x86_64, the following messages appear during
> > boot:
> >
> > integrity: Loading X.509 certificate: UEFI:db
> > integrity: Problem loading X.509 certificate -74
>
> Thanks for the report.  Does the patch below resolve the issue?
>
> -- >8 --
>
> From: Lukas Wunner <lukas@wunner.de>
> Subject: [PATCH] X.509: Support Subject Key Identifier longer than 127 by=
tes
>
> =C3=98rjan reports that an X.509 certificate provided by the UEFI firmwar=
e on
> a Lenovo Yoga Pro 7 14IMH9 cannot be parsed by x509_process_extension()
> because it incorrectly assumes that the Subject Key Identifier never
> exceeds 127 bytes.  Larger sizes are encoded in ASN.1 "long form", which
> the function does not support.
>
> Overcome this limitation by introducing an asn1_decode_length() helper
> supporting both "short form" and "long form" length encoding and use it
> in x509_process_extension() to determine the length of the Subject Key
> Identifier.
>
> Reported-by: "=C3=98rjan K. Albriktsen" <orjan.albriktsen@gmail.com>
> Closes: https://lore.kernel.org/r/CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmr=
hYEc0Rc3ciPg@mail.gmail.com/
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> ---
>  crypto/asymmetric_keys/x509_cert_parser.c | 14 +++++---
>  include/linux/asn1_decoder.h              |  3 ++
>  lib/asn1_decoder.c                        | 39 +++++++++++++++++++++++
>  3 files changed, 51 insertions(+), 5 deletions(-)
>
> diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetri=
c_keys/x509_cert_parser.c
> index bfd10f0195e0..c14fbbffb4a4 100644
> --- a/crypto/asymmetric_keys/x509_cert_parser.c
> +++ b/crypto/asymmetric_keys/x509_cert_parser.c
> @@ -574,6 +574,7 @@ int x509_process_extension(void *context, size_t hdrl=
en,
>         struct x509_parse_context *ctx =3D context;
>         struct asymmetric_key_id *kid;
>         const unsigned char *v =3D value;
> +       size_t llen, _vlen;
>
>         pr_debug("Extension: %u\n", ctx->last_oid);
>
> @@ -581,14 +582,17 @@ int x509_process_extension(void *context, size_t hd=
rlen,
>                 /* Get hold of the key fingerprint */
>                 if (ctx->cert->skid || vlen < 3)
>                         return -EBADMSG;
> -               if (v[0] !=3D ASN1_OTS || v[1] !=3D vlen - 2)
> +               if (v[0] !=3D ASN1_OTS)
>                         return -EBADMSG;
> -               v +=3D 2;
> -               vlen -=3D 2;
> +               if (asn1_decode_length(v, vlen, &llen, &_vlen))
> +                       return -EBADMSG;
> +               if (vlen !=3D 1 + llen + _vlen)
> +                       return -EBADMSG;
> +               v +=3D 1 + llen;
>
> -               ctx->cert->raw_skid_size =3D vlen;
> +               ctx->cert->raw_skid_size =3D _vlen;
>                 ctx->cert->raw_skid =3D v;
> -               kid =3D asymmetric_key_generate_id(v, vlen, "", 0);
> +               kid =3D asymmetric_key_generate_id(v, _vlen, "", 0);
>                 if (IS_ERR(kid))
>                         return PTR_ERR(kid);
>                 ctx->cert->skid =3D kid;
> diff --git a/include/linux/asn1_decoder.h b/include/linux/asn1_decoder.h
> index b41bce82a191..e69934fb4cb1 100644
> --- a/include/linux/asn1_decoder.h
> +++ b/include/linux/asn1_decoder.h
> @@ -18,4 +18,7 @@ extern int asn1_ber_decoder(const struct asn1_decoder *=
decoder,
>                             const unsigned char *data,
>                             size_t datalen);
>
> +int asn1_decode_length(const unsigned char *data, size_t datalen, size_t=
 *llen,
> +                      size_t *vlen);
> +
>  #endif /* _LINUX_ASN1_DECODER_H */
> diff --git a/lib/asn1_decoder.c b/lib/asn1_decoder.c
> index 5738ae286b41..530956994109 100644
> --- a/lib/asn1_decoder.c
> +++ b/lib/asn1_decoder.c
> @@ -518,5 +518,44 @@ int asn1_ber_decoder(const struct asn1_decoder *deco=
der,
>  }
>  EXPORT_SYMBOL_GPL(asn1_ber_decoder);
>
> +/**
> + * asn1_decode_length - Decode length of an ASN.1 TLV triplet
> + * @data: Pointer to the TLV triplet
> + * @datalen: Length of @data buffer
> + * @llen: Returns the length of the TLV's Length component
> + * @vlen: Returns the length of the TLV's Value component
> + *
> + * Decode the length of an ASN.1 Type/Length/Value triplet and return it=
 in
> + * @llen and @vlen.  Supports short and long form encoding, but not inde=
finite
> + * length encoding for simplicity.  Supports only a @vlen up to 4 GBytes=
.
> + * Caller must ensure that @datalen is >=3D 2.
> + *
> + * Return 0 on success or -EBADMSG on insufficient @datalen or overflow.
> + */
> +int asn1_decode_length(const unsigned char *data, size_t datalen, size_t=
 *llen,
> +                      size_t *vlen)
> +{
> +       u32 longform =3D 0;
> +
> +       if (data[1] < 128) {
> +               *vlen =3D data[1];
> +               *llen =3D 1;
> +               return 0;
> +       }
> +
> +       *llen =3D data[1] & 0x7f;
> +       if (*llen + 2 > datalen)
> +               return -EBADMSG;
> +       if (*llen > sizeof(longform))
> +               return -EBADMSG;
> +
> +       memcpy(&longform + sizeof(longform) - *llen, data + 2, *llen);
> +       *vlen =3D be32_to_cpu(longform);
> +       *llen +=3D 1;
> +
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(asn1_decode_length);
> +
>  MODULE_DESCRIPTION("Decoder for ASN.1 BER/DER/CER encoded bytestream");
>  MODULE_LICENSE("GPL");
> --
> 2.53.0
>
