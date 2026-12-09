Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846657;
	b=sjv4yFtWObNw98oZ+3JZlalXe7KVq2XprhkSoNUQb7NSzjLEVNp4am/uidqBOWClSyo7
	 E08WTxxx3w0nZ92wTNRoWRZXkjypuHEy/EXZLOC67WTc9+/CAq8ZE97wJWccj3CHeB4pZ
	 7FIKL+iP005d8jEfkbvkgkA1nUooA7OkSz5UVRO7Sw506dcc9zPODJXot+BuK5iskE6x9
	 +QIelqX0gHVFtyYY4/vsnLkcNTPU9VDgZYeAqH9Nks6Ec9eVqV+UrLroQ0jASE+Az5AwR
	 /oDBKPdjWjsSU/XiX36gO6u9g6tH2Iz6JOcidaOOkQsMluXzrwtUUlb7zqBde0x/3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aiqge/2lj9S7B+CMAJSbqMWP44upf38m8ieYQku6New=;
	b=g3+EU0xCoD6zrvG6wcXhTEDCBIjhiFulJ/aG4D+m7OnRlXhIuK4F3kH/FHT1wwcb2EUR
	 wpalvsj7zKrvZjEWgIU/BqiolIPfLJfMHq300wh5fUo31Kt7yGgwsG4ijWG0CpPB6yzTw
	 6uQQC3U94fRdRS+F3j9CxusBxFKPRAIk5em6SOrE4akETu4M83gl9in0nr4WPYdf5Xxkp
	 sHh67hg7bE+NEu9ynALAaVOrooMco7bUF3Nfvuds7Dwy8d8cwp00J8c0+VdndE3OVKoLO
	 HoiB5CTd+m1TEf/fOZE0032DS/2061Cilx0cb84BbUch/LAXFT3f1E/0a/wTFlTfVjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0440afX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F19A606A31D;
	Wed,  9 Dec 2026 20:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0440afX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C3E1F0092B;
	Wed,  9 Dec 2026 20:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846657;
	bh=aiqge/2lj9S7B+CMAJSbqMWP44upf38m8ieYQku6New=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o0440afXEZKPbc0EytjWfEm2fo1azzlA0R5xseb/IgEHxZ52HOTSZxavyWd4oC+hu
	 qyM3ySxR2o2JWBpjsSlKvVOHUgHlnBzhztVkDqs2uITWiJnWATvnsNN28SUQqNedA0
	 h8BUmLKL6GInzEx9G6VY5tJFcN5Laqrbn44uM4atf+4d64klcT9Yw7OVqq/WTM8lhw
	 0OPTp6Sd0Lz6+E719rJOjv2+P2ja80JbS0sZma2Oe654RiyexMSroUvY3jyNO8zFg8
	 WTSIty7rYYFB9y1pbh1+s6qTpEirla+7d6DJR0l9y4IBzV7vjIhR+pRXli9B4sxKYG
	 kEF3RPOFrpXQw==
Message-ID: <sashiko-outbox-259580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/2] crypto: asymmetric_keys/x509 - Use the obsolete
 authorityKeyIdentifier
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Vrachnis" <john.al.vra@gmail.com>, "David Howells" <dhowells@redhat.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Ignat Korchagin" <ignat@linux.win>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
In-Reply-To: <20261209-x509-obsolete-akid-v1-1-508e015502b6@gmail.com>
References: <20261209-x509-obsolete-akid-v1-0-508e015502b6@gmail.com>
 <20261209-x509-obsolete-akid-v1-1-508e015502b6@gmail.com>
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
Date: Wed, 09 Dec 2026 20:04:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: x509_note_old_akid() breaks auth_ids[2] Issuer DN
  fallback
- [Low] crypto: x509_note_old_akid() skips trailing ASN.1 validation and
  auth_ids[0]
--

commit 95ac50aa0fab3366922b3de24c00bdffb1f8f95e
Author: John Vrachnis <john.al.vra@gmail.com>

crypto: asymmetric_keys/x509 - Use the obsolete authorityKeyIdentifier

This commit adds recognition for the obsolete authorityKeyIdentifier
extension (OID 2.5.29.1) in the X.509 certificate parser.  When no RFC
5280 authorityKeyIdentifier (2.5.29.35) is present, it extracts the [0]
keyIdentifier field into cert->sig->auth_ids[1].

> diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetri=
c_keys/x509_cert_parser.c
> index bfd10f0195e01..aa497715bf1f5 100644
> --- a/crypto/asymmetric_keys/x509_cert_parser.c
> +++ b/crypto/asymmetric_keys/x509_cert_parser.c

[ ... ]

> @@ -55,6 +57,60 @@ void x509_free_certificate(struct x509_certificate *ce=
rt)
>  }
>  EXPORT_SYMBOL_GPL(x509_free_certificate);
> =20
> +/*
> + * Take the keyIdentifier from the obsolete authorityKeyIdentifier exten=
sion

[ ... ]

> + * certIssuer is a Name, not GeneralNames, so x509_akid_decoder can't pa=
rse
> + * it.  Only the keyIdentifier is used.  If the extension is malformed o=
r has
> + * no keyIdentifier, ignore it, as we did before it was recognised.
> + */
> +static int x509_note_old_akid(struct x509_parse_context *ctx)
> +{

[ ... ]

> +	/* [0] IMPLICIT OCTET STRING, short form length */
> +	if (vlen < 2 || v[0] !=3D (ASN1_CONT << 6) ||
> +	    v[1] =3D=3D 0 || v[1] >=3D 0x80 || v[1] > vlen - 2)
> +		return 0;
> +
> +	kid =3D asymmetric_key_generate_id(v + 2, v[1], "", 0);

[Severity: Low]
Does x509_note_old_akid() actually ignore malformed extensions?  After
checking the [0] keyIdentifier header, it never inspects the remaining
vlen - 2 - v[1] bytes, so truncated or garbage trailing fields are
silently accepted and auth_ids[1] is still populated.

Leaving [1] certIssuer and [2] certSerialNumber unparsed also keeps
auth_ids[0] NULL, so x509_check_for_self_signed() misses a conflicting
issuer and serial alongside a matching keyIdentifier, and issuer-only
extensions remain unhandled.

Also, (ASN1_CONT << 6) duplicates SEQ_TAG_KEYID already defined in this
file.  Decoding 2.5.29.1 via asn1_ber_decoder() and reusing
x509_akid_note_kid(), x509_akid_note_name(), and x509_akid_note_serial()
would validate the full SEQUENCE and populate auth_ids[0] uniformly.

> +	if (IS_ERR(kid))
> +		return PTR_ERR(kid);
> +	pr_debug("obsolete authkeyid %*phN\n", kid->len, kid->data);
> +	ctx->cert->sig->auth_ids[1] =3D kid;

[Severity: Medium]
Can setting auth_ids[1] from the obsolete 2.5.29.1 extension cause a
regression when verifying against a CA certificate that has no
subjectKeyIdentifier?

Previously, auth_ids[0] and auth_ids[1] were both NULL, so
find_asymmetric_key() and key_or_keyring_common() fell back to matching
auth_ids[2] against the CA's Subject DN (kids->id[2]).

With auth_ids[1] populated, find_asymmetric_key() takes the id_1 branch
and searches only kids->id[0..1] without falling back to id_2, so
previously accepted legacy chains fail with -ENOKEY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-x509-obsol=
ete-akid-v1-0-508e015502b6@gmail.com?part=3D1
