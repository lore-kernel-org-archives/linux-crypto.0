Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372115;
	b=SuRdd48yfBHOAxXSAFxGzEvyBP91XZD30B1uGlOpy5ybcKknU27uc1h04CyOZdGW9zjg
	 pYmeHizyR4XjZmu6XCjMVCiLlrPaSltX7EnCgQMZPLk/Ns/Ys2c5Yd1XtkNgNX7COwms1
	 8AN6DkwtVnX8KJlJw4X8tGIREk2hTl5IyER9JfJDtrnSeOzWly+iYui1Zo4lE7VBhUCFN
	 fcU1yJvV0vWcZSuMVvXDr6RCpaCJvP/wkYvAKaafpu/2C7K9Os8LQ0sJda05LX9iIhjF2
	 EhAn1QcnO/p+eXis9ozOPFYxMgn4wHJDLmornBM4B0xK8spLa4coSxXauTjT2yZCZ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NRrKSyxx+e/Z+gSR5G+mbSJtFy3w3TZG2NnYNtALtOk=;
	b=zmy/JEEG9uYoxzZaD/eeIK0PxKiN9i5q8bTgeFMBnn/zHzuJyYT9kfMvcTZ5pxFS9SPH
	 qG4WOFexjeamQGTwRG0e4Yq4hgJ8Aw7X9SWaG+Jkguh69dz8IeUaLwyx96VxhSVcs5HU3
	 Zg1xnIfqAamMzu3XnA78Y3jAnOiahQFQDZh7TTVN23CRVRQogUlqbz9FbEcf+L8VZXMMf
	 cUW/ldUqDnycMeUaGsaGsS1TEsreq6KeBim1ep9QIlE9pgNj2LRxSEwkY8eWLrV1UEPat
	 fW3ahqbYlkHZWaV0qt3GQ0Uc82b4YO8vPWhdEng8HGQgxXskePVwWF71H4YTRrC9wmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip5SfoTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD3A606A31F;
	Sun, 27 Dec 2026 11:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip5SfoTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBB7F1F000D9;
	Sun, 27 Dec 2026 11:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798372115;
	bh=NRrKSyxx+e/Z+gSR5G+mbSJtFy3w3TZG2NnYNtALtOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ip5SfoTDYgn7vDSRD9fCENvN0YMT2l/leG9ngysXjiTziQzS2yVkcjcb4MKt/pGVz
	 WiSh5OJwYkltQCZrIBqBE3h2WdmBnYnZETq+iqIfHOw6bPg5tif9AO14pWS1UrlEqe
	 Q57auwEx5FZDlAkjdru3IMXXGZnxoJEV5z/okERNBuRLmTrqAStBwFiId1jGKTy6wS
	 ulL0P1JMY2DJfQvBtQAUj5TatOoithmC528Bxk5dNEF2ze5TpdCgxFk3JrKd2BezG5
	 k18DASFcN9yiSc63dx1FXBvHhwXfgeGgbTOdO4lCctcsSBqLAIlJHaEHUPhCpWRYWN
	 q84v4UJfJpS9A==
Message-ID: <sashiko-outbox-289560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] X.509: Support loading certificates larger than
 65535 bytes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lukas Wunner" <lukas@wunner.de>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "David Howells" <dhowells@redhat.com>, "Ignat Korchagin" <ignat@linux.win>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, "Orjan
 Albriktsen" <orjan.albriktsen@gmail.com>
In-Reply-To: <4285cf28ebd2a5c9821f41c32116993b81f3cdf7.1798270512.git.lukas@wunner.de>
References: <cover.1798270512.git.lukas@wunner.de>
 <4285cf28ebd2a5c9821f41c32116993b81f3cdf7.1798270512.git.lukas@wunner.de>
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
Date: Sun, 27 Dec 2026 11:48:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] X.509: certificates > 65535 bytes still fail in
  asn1_ber_decoder()
- [Medium] X.509: 32-bit size_t overflow in x509_load_certificate_list()
--

commit 805ae4d08ec8b729fc497aacd83c5195a87cc9b4
Author: Lukas Wunner <lukas@wunner.de>

X.509: Support loading certificates larger than 65535 bytes

This commit replaces the hardcoded two-byte length check in
x509_load_certificate_list() with asn1_decode_length() so that
certificates larger than 65535 bytes can be parsed from a certificate
list.

> diff --git a/crypto/asymmetric_keys/x509_loader.c b/crypto/asymmetric_key=
s/x509_loader.c
> index 373b5106e1032..9d75025595b06 100644
> --- a/crypto/asymmetric_keys/x509_loader.c
> +++ b/crypto/asymmetric_keys/x509_loader.c

[ ... ]

> @@ -8,23 +9,21 @@ int x509_load_certificate_list(const u8 cert_list[],
>  			       const unsigned long list_size,
>  			       const struct key *keyring)
>  {
> +	size_t plen, llen, vlen;
>  	key_ref_t key;
>  	const u8 *p, *end;
> -	size_t plen;
> =20
>  	p =3D cert_list;
>  	end =3D p + list_size;
>  	while (p < end) {
> -		/* Each cert begins with an ASN.1 SEQUENCE tag and must be more
> -		 * than 256 bytes in size.
> -		 */
> +		/* Each cert begins with an ASN.1 SEQUENCE tag */
>  		if (end - p < 4)
>  			goto dodgy_cert;
> -		if (p[0] !=3D 0x30 ||
> -		    p[1] !=3D 0x82)
> +		if (p[0] !=3D 0x30)
>  			goto dodgy_cert;
> -		plen =3D (p[2] << 8) | p[3];
> -		plen +=3D 4;
> +		if (asn1_decode_length(p, end - p, &llen, &vlen))
> +			goto dodgy_cert;

[Severity: Medium]
Can certificates larger than 65535 bytes actually be loaded yet?

x509_load_certificate_list() passes the certificate to
key_create_or_update() -> x509_key_preparse() -> x509_cert_parse() ->
asn1_ber_decoder(), which still rejects inputs above 65535 bytes:

lib/asn1_decoder.c:asn1_ber_decoder() {
    ...
	if (datalen > 65535)
		return -EMSGSIZE;
    ...
}

asn1_ber_decoder() also uses unsigned short for its constructed stacks
and rejects long-form lengths longer than 2 octets with -EBADMSG.  As a
result, every certificate over 65535 bytes still fails to load with
-EMSGSIZE.

In addition, struct x509_parse_context stores o_offset, cn_offset, and
email_offset as u16, which will truncate offsets past 65535 once
asn1_ber_decoder() is widened.

> +		plen =3D 1 + llen + vlen;
>  		if (plen > end - p)
>  			goto dodgy_cert;

[Severity: Medium]
Can 1 + llen + vlen overflow size_t on 32-bit architectures?

When asn1_decode_length() parses a 4-byte long-form length (0x84), it
returns llen =3D=3D 5 and vlen up to 0xffffffff.  On 32-bit kernels, a
malformed 6-byte entry starting with 0x30 0x84 0xff 0xff 0xff 0xfa
wraps plen to 0 and bypasses the plen > end - p check.

Because p +=3D plen then fails to advance p, the while (p < end) loop
spins indefinitely while logging errors.  Using
check_add_overflow(1 + llen, vlen, &plen) prevents the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798270512.gi=
t.lukas@wunner.de?part=3D2
