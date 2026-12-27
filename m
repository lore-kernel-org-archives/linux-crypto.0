Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405528;
	b=wBZNWyAGRHdcqh6MwcIUcyj7VjeSqpbKHYYJbYtBndbidO0tvLH+VSK4GwQJVRgfBKiJ
	 7gNT11YmAr1TjW/gbmSBjC6Neq2U25cKji5hQ3EQXmhOle4lDELNLsA91wRK35eS1Zx5s
	 v5tk6P8Az79Ga2gtmxF+f19YvpvgSOJpss07mE2FSmc7eHfWrhSAtt7tlyinlHe1mjzgZ
	 K8sNw42USCjmjIwKVFBNHTVpduP/QIMeAxuMCyViD1edyqzBwct47ibRzOXJt3wYhCXDP
	 DV9mGI6TFBrVPLrnp1BM+Qq+mOX/Z3746KIHyCjfB681t6sT1GUja4lCBeCa022IV2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405528;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LVXPAQzOMXyfxTDPmv1xWj4mXBmpxZKKaVxMaK+FxO0=;
	b=3nCvTM/mqnIH5xJh+acW7SHQQ729ddWtX8KK8LkbmqUMYZjxfNcNJ9cT8wVS8s7w0Djx
	 v2IRdql9gBLXaHL+iXI761zr1aK9CZkwdKAaz8G9Im/kvyP4xwL+131quPUWm8jgNNT3D
	 Xw4b8oZ8YnKr0NEf56hApX54O0JrnAhJlM/MV4EuyjVJN1d9/6E3uZkfcN/sffrE1p26S
	 TxVX1wFARbGOY59ZDLQFleghpvJh5kZdmiRilOO5jisyfoR+qbw1Q6F//KrRJSaCfRnCi
	 R2/dHdj1FIKi69AiKc0xQ3Zl/HHzl3jdbMkvjh1Q7MHDuLsiZQ4baxddmZ3ZFc49mOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF07606A329
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 21:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF07606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-483c607ccb4so3069766fac.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 13:05:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405527; x=1799010327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVXPAQzOMXyfxTDPmv1xWj4mXBmpxZKKaVxMaK+FxO0=;
        b=vo8W6NbU/9/qIwbFWT5vkl3VkewtKJnoQwVFoJLLqxPw/sLumnkXRvHDZ/XbLwZBbM
         4n3kKC+Whm8sohdj7Yp2bOIu1Ieo26DzOyZTaq92EL62/R2PEQHMyS4x4k1EcxCHZ/+1
         HK2wxd7QEgkYh351RgApPEl7QrFy7/m52E+0P+u5WNaTqFl0IibgmSD1Ny0LybDQZNpf
         LV9Fwy/1zmgyPcu1Xn8CoO01gjJATmuipbXUQoJ0Kc9Zk2AoXG/vAuaBSrcrVH4A7S65
         ytuZ+fY/LWO++tg+Y9Eojm3BtSCebDA8HqCHySi/8Kmd0yNCAG8yIjq+Qej7hVd0f1Pd
         dE9Q==
X-Forwarded-Encrypted: i=1; AL+hErHje6z2IffUvK7C49EFNwl8Jek4qbRBWYrUFXpiavqMuBkzdMJj72DgWk+1bhKnGU1P4BryMQg5BRNgeg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1y9BuJt2D4/YpA0Ko4B09jvf65rn9R3JRb0MyS5AkIiva7dqx
	5DLmReb/kC+sFGXyXsYtLer941bxeeqjwr/PpPtGTGW3T4jiJobsvM0e8N7hWxRyO+Q=
X-Gm-Gg: AZFdTZe74B69x+58zbGkqLaTAKmAX/YcUkeTecwQKuDrwXvbXQfEJQO+IOoqbPG1Euv
	CI6V98k257wmcr9FRAHh0gGADd5HKAD2329GpmWI7bKuHj8ucX6C6i2J51qCAwdzNtT37bHgEYm
	x6FmmQLj+heZgHZwsL8zZkFu0+UsFgHWovYnR3x4fNx+lGP4ACByaqJovbhuRBwFL/sYy+6SRUQ
	xisr9apINohu57qVbacW+RYupytEV6OBM5VaoSkMMJpBWRt7GS1ustxspordAFGtyVuq/9FDLvQ
	q384WcR2um7mNDyHQ5EyVHArQaIKjq/EQ6EV3P9szDgdye7PfavTEg2+3UN440/m9Z1Erzjwlqn
	UbrejprnR1fjhi5+iBhQLi02KLi9dwTRJ8rqtpZfif89dfcYRBXZj32HDVLSz/paEQ6u41X3M47
	q6m8Y1sUlFHfdDYAPsrcEU5OLtAiIO6hKntzwCGmbKnn2FLKsi5Z/plkbqaxTbQpfkIVAISK9M1
	rV+GfEiNGawTaxrSyINyk3eTvns89vMF5JNyj/drTIbVwtUL31cYEETMbv7Fnb1Ge4pg3lWQV3f
	AKNh+JbFvNb5Xsbm2oelgst+i9KbQlKEw7o2pm0A6vnzJloCFoQZDbAOCxejEWApLLi7YvkF3ts
	SaGcIiA==
X-Received: by 2002:a05:6808:1911:b0:503:8f9d:f11b with SMTP id 5614622812f47-5899d3b2368mr16761149b6e.43.1798405527008;
        Sun, 27 Dec 2026 13:05:27 -0800 (PST)
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com. [209.85.161.51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm14668863b6e.16.2026.12.27.13.05.26
        for <linux-crypto@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:05:26 -0800 (PST)
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-721201be263so2197950eaf.3
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 13:05:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH71Dj6I+pPE5Q0B3eQhLcGNsBrm89Y6Ao8qO7F0HsG2facLq0u9ZDiZpWWgKIrriNzqpKKX/RMj9yeEZI=@vger.kernel.org
X-Received: by 2002:a05:6820:2a3:b0:700:52ae:7e4a with SMTP id
 006d021491bc7-73ac696223cmr9914941eaf.71.1798405526399; Sun, 27 Dec 2026
 13:05:26 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798270512.git.lukas@wunner.de> <8efea256fb8e9af0484b7e524fd2800d7f490e80.1798270512.git.lukas@wunner.de>
In-Reply-To: <8efea256fb8e9af0484b7e524fd2800d7f490e80.1798270512.git.lukas@wunner.de>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:05:15 +0000
X-Gmail-Original-Message-ID: <CAOs+rJVFLNx-CzXQuCxkAmM_oF5nKwfqk4KniDbL1Y5wqa7bCA@mail.gmail.com>
X-Gm-Features: Aa3M54qPGotxkMchdWJ6xPs6UdAiLN_QL59fGPfDvD7de2Wg1uluf-cWT2mn-Cw
Message-ID: <CAOs+rJVFLNx-CzXQuCxkAmM_oF5nKwfqk4KniDbL1Y5wqa7bCA@mail.gmail.com>
Subject: Re: [PATCH 1/2] X.509: Support Subject Key Identifier larger than 127 bytes
To: Lukas Wunner <lukas@wunner.de>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	David Howells <dhowells@redhat.com>, keyrings@vger.kernel.org, 
	linux-crypto@vger.kernel.org, Orjan Albriktsen <orjan.albriktsen@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:39=E2=80=AFAM Lukas Wunner <lukas@wunner.de> wro=
te:
>
> =C3=98rjan reports that an X.509 certificate provided by the UEFI firmwar=
e on
> a Lenovo Yoga Pro 7 14IMH9 cannot be parsed by x509_process_extension()
> because the function incorrectly assumes that the Subject Key Identifier
> never exceeds 127 bytes:  Larger sizes are encoded in ASN.1 "long form",
> which the function does not support.
>
> Overcome this limitation by introducing an asn1_decode_length() helper
> supporting both "short form" and "long form" length encoding and use it
> in x509_process_extension() to determine the length of the Subject Key
> Identifier.
>
> Reported-by: =C3=98rjan K. Albriktsen <orjan.albriktsen@gmail.com>
> Tested-by: =C3=98rjan K. Albriktsen <orjan.albriktsen@gmail.com>
> Closes: https://lore.kernel.org/r/CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmr=
hYEc0Rc3ciPg@mail.gmail.com/
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> ---
>  crypto/asymmetric_keys/x509_cert_parser.c | 14 ++++++----
>  include/linux/asn1_decoder.h              |  3 +++
>  lib/asn1_decoder.c                        | 45 +++++++++++++++++++++++++=
++++++
>  3 files changed, 57 insertions(+), 5 deletions(-)
>
> diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetri=
c_keys/x509_cert_parser.c
> index bfd10f0..c14fbbf 100644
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

Given that we declared asn1_decode_length() returning proper error
code, how about capturing the return code as ret here and returning
ret, if non-zero (in case it will return other error codes in the
future)?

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
> index b41bce8..e69934f 100644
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
> index 5738ae2..451eb5a7 100644
> --- a/lib/asn1_decoder.c
> +++ b/lib/asn1_decoder.c
> @@ -518,5 +518,50 @@ int asn1_ber_decoder(const struct asn1_decoder *deco=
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
> + * Caller must ensure that @datalen is >=3D 2.  Caller is responsible fo=
r
> + * checking that @datalen equals or exceeds the returned length of the
> + * TLV triplet, which is 1 + @llen + @vlen.
> + *
> + * Return 0 on success or -EBADMSG on indefinite length encoding, insuff=
icient
> + * @datalen or overflow.
> + */
> +int asn1_decode_length(const unsigned char *data, size_t datalen, size_t=
 *llen,
> +                      size_t *vlen)
> +{
> +       __be32 longform =3D 0;
> +
> +       if (data[1] < ASN1_INDEFINITE_LENGTH) {
> +               *vlen =3D data[1];
> +               *llen =3D 1;
> +               return 0;
> +       }
> +
> +       if (data[1] =3D=3D ASN1_INDEFINITE_LENGTH)
> +               return -EBADMSG; /* unsupported for now */
> +
> +       *llen =3D data[1] & ~ASN1_INDEFINITE_LENGTH;
> +       if (*llen + 2 > datalen)
> +               return -EBADMSG;
> +       if (*llen > sizeof(longform))
> +               return -EBADMSG;
> +
> +       memcpy((u8 *)&longform + sizeof(longform) - *llen, data + 2, *lle=
n);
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

Ignat
