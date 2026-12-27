Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372467;
	b=scOqHgthKhVpdHZFgjLYbeD8e6Cuo4QpY6RKa6wRN/xVA68Em7POfDsdJSyR0JzmZklw
	 pBB1e4izQXu12KjMLZ8mrs/H+WkUrmPA6ztrd+jOBxY8/uTdVOflf7VDICFXEoibeUS7a
	 aWQ9Tz5g0CL4LP2aN3M2aDK5aggPIIC+15o0W0LO7eWvGuwQYUTdJqbNdSwKB+1XA0XhW
	 mNyn39iHilzqvqfawlyZnblWTIwi6aWOcICw6gYqTWbyd0ok1UwTWCuyoHO9L7Oovi56T
	 1zWiFYXiHk1q3oa+dkS0w6PeYfvm1FRucOV/055NYxmxlQqGurNZRPohRlkJANQTWiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OKJ6am0NQSCT0nSp7R1i1PAuVpODI89DbNGnLA5vuUY=;
	b=sv6JsgDB47Js50nZ4Q7qt/XnVQI6mTC3mNYz2ZeQEwpVJ4kLtlpsVr1ioz6yXHcknJxV
	 NwTHOgBKkqPkrfxXZwB3kew59hcUeziUhYM+1Joc39egpz5ziOYQ9h6pBPZKYQqcwIoFC
	 OpzVEbskQL5Dc5658dfnyUZs+Ze/RYwADqwFZCv3wZfrXsRrLQ+tVRtSq/YgRvZ1vHzsk
	 F157cxKilSyVgp9JvbE/O6b6z9EZg6aw4miSkUHAWgjpdfgXGxCpXz38Sh3KCdxzqtVZJ
	 rkZT95uZSBAquBJQQuM4HXqlBv6QVqUP/nSitfrFQhyrp5fWXpNMSMbf7NgBA/jZVug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMfcP7fz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8C1606A31A;
	Sun, 27 Dec 2026 11:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMfcP7fz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5CB1F000D9;
	Sun, 27 Dec 2026 11:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798372466;
	bh=OKJ6am0NQSCT0nSp7R1i1PAuVpODI89DbNGnLA5vuUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FMfcP7fzdPIyOPyY5BOUphtEmVB4sTPOcdUlfo6k8mw+wAxTsb26v9wlLv5AFUy7O
	 atFrKIkdZhHNRxfJccrFeCw0pe2PiFEZiupU+xKAfgpqXmVNPujnXBfOhjTqr1nfi2
	 Ng0gNkSk+r86gX05ax2VNn3uQCHz1C6ll8rYQDos7J/7ifdaLRP+kCM/In3ydFpkkw
	 QWgzSXfaNwjbhDHaIskn0rZeSOiqop+JpWnKnFrULvJDX5/c5gSIt9lKXIvWnpGdrf
	 XgyIOE9RJxvPAATAtIyEGZ+eAjXjScYhIM93bpkziD3+N3e6YKwt1Vpi++9dFeI2i2
	 Ye1te3oLka+fw==
Message-ID: <sashiko-outbox-289564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] X.509: Support Subject Key Identifier larger than
 127 bytes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lukas Wunner" <lukas@wunner.de>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "David Howells" <dhowells@redhat.com>, "Ignat Korchagin" <ignat@linux.win>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, "Orjan
 Albriktsen" <orjan.albriktsen@gmail.com>
In-Reply-To: <8efea256fb8e9af0484b7e524fd2800d7f490e80.1798270512.git.lukas@wunner.de>
References: <cover.1798270512.git.lukas@wunner.de>
 <8efea256fb8e9af0484b7e524fd2800d7f490e80.1798270512.git.lukas@wunner.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 11:54:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] X.509: zero-length long-form SKID accepted in
  x509_process_extension()
- [Medium] asn1: asn1_decode_length() allows 32-bit size_t overflow in 1
  + llen + vlen
- [Low] X.509: missing Fixes trailer for SKID parsing bug in
  x509_process_extension()
--

commit 4a5ac0fadb1a290c0ca500b830d77da21f1ce152
Author: Lukas Wunner <lukas@wunner.de>

> X.509: Support Subject Key Identifier larger than 127 bytes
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

[Severity: Low]
This fixes a bug in X.509 Subject Key Identifier parsing introduced when
the parser was added.  Should this include:

  Fixes: c26fd69fa009 ("X.509: Add a crypto key parser for binary (DER) X.5=
09 certificates")

> diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetri=
c_keys/x509_cert_parser.c
> index bfd10f0195e01..c14fbbffb4a48 100644
> --- a/crypto/asymmetric_keys/x509_cert_parser.c
> +++ b/crypto/asymmetric_keys/x509_cert_parser.c

[ ... ]

> @@ -581,14 +582,17 @@ int x509_process_extension(void *context, size_t hd=
rlen,
>  		/* Get hold of the key fingerprint */
>  		if (ctx->cert->skid || vlen < 3)
>  			return -EBADMSG;
> -		if (v[0] !=3D ASN1_OTS || v[1] !=3D vlen - 2)
> +		if (v[0] !=3D ASN1_OTS)
>  			return -EBADMSG;
> -		v +=3D 2;
> -		vlen -=3D 2;
> +		if (asn1_decode_length(v, vlen, &llen, &_vlen))
> +			return -EBADMSG;
> +		if (vlen !=3D 1 + llen + _vlen)
> +			return -EBADMSG;
> +		v +=3D 1 + llen;
> =20
> -		ctx->cert->raw_skid_size =3D vlen;
> +		ctx->cert->raw_skid_size =3D _vlen;
>  		ctx->cert->raw_skid =3D v;
> -		kid =3D asymmetric_key_generate_id(v, vlen, "", 0);
> +		kid =3D asymmetric_key_generate_id(v, _vlen, "", 0);

[Severity: Medium]
Can a non-canonical long-form zero-length SKID bypass the minimum length
check here?

Previously, vlen >=3D 3 and v[1] =3D=3D vlen - 2 ensured a non-empty SKID.
Now { ASN1_OTS, 0x81, 0x00 } passes vlen < 3, decodes llen =3D 2 and
_vlen =3D 0, and sets cert->raw_skid to a non-NULL one-past-end pointer
with raw_skid_size =3D=3D 0 and a zero-length cert->skid.

x509_key_preparse() then skips the fallback to cert->raw_serial because
it tests cert->raw_skid rather than raw_skid_size, and
asymmetric_key_id_same() treats any two zero-length IDs as equal.
Rejecting !_vlen after asn1_decode_length() restores the old invariant.

[ ... ]

> diff --git a/lib/asn1_decoder.c b/lib/asn1_decoder.c
> index 5738ae286b41e..451eb5a78cb70 100644
> --- a/lib/asn1_decoder.c
> +++ b/lib/asn1_decoder.c
> @@ -518,5 +518,50 @@ int asn1_ber_decoder(const struct asn1_decoder *deco=
der,
>  }
>  EXPORT_SYMBOL_GPL(asn1_ber_decoder);
> =20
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
> + * length encoding for simplicity.  Supports only a @vlen up to 4 GBytes.
> + * Caller must ensure that @datalen is >=3D 2.  Caller is responsible for
> + * checking that @datalen equals or exceeds the returned length of the
> + * TLV triplet, which is 1 + @llen + @vlen.
> + *
> + * Return 0 on success or -EBADMSG on indefinite length encoding, insuff=
icient
> + * @datalen or overflow.
> + */
> +int asn1_decode_length(const unsigned char *data, size_t datalen, size_t=
 *llen,
> +		       size_t *vlen)
> +{
> +	__be32 longform =3D 0;
> +
> +	if (data[1] < ASN1_INDEFINITE_LENGTH) {
> +		*vlen =3D data[1];
> +		*llen =3D 1;
> +		return 0;
> +	}
> +
> +	if (data[1] =3D=3D ASN1_INDEFINITE_LENGTH)
> +		return -EBADMSG; /* unsupported for now */
> +
> +	*llen =3D data[1] & ~ASN1_INDEFINITE_LENGTH;
> +	if (*llen + 2 > datalen)
> +		return -EBADMSG;
> +	if (*llen > sizeof(longform))
> +		return -EBADMSG;
> +
> +	memcpy((u8 *)&longform + sizeof(longform) - *llen, data + 2, *llen);
> +	*vlen =3D be32_to_cpu(longform);
> +	*llen +=3D 1;
> +
> +	return 0;
> +}

[Severity: Medium]
Can 1 + *llen + *vlen overflow a 32-bit size_t in callers following the
documented check?

asn1_decode_length() returns *llen =3D 5 and *vlen up to 0xffffffff without
verifying that *vlen fits in datalen.  On 32-bit kernels, a 6-byte input
like { 0x30, 0x84, 0xff, 0xff, 0xff, 0xfa } yields *llen =3D 5 and
*vlen =3D 0xfffffffa, so 1 + llen + vlen wraps modulo 2^32 to 0.

In commit "X.509: Support loading certificates larger than 65535 bytes",
x509_load_certificate_list() computes plen =3D 1 + llen + vlen and checks
plen > end - p; that wraparound bypasses the bounds check and causes an
infinite loop at p +=3D plen.

Checking *vlen against the remaining buffer space inside
asn1_decode_length() (*vlen > datalen - 1 - *llen for long form and
*vlen > datalen - 2 for short form) would prevent the overflow for all
callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798270512.gi=
t.lukas@wunner.de?part=3D1
