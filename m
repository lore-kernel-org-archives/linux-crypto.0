Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846244;
	b=ToT9HBJQAvmk1xyVq+uvHl16Wp3q6hwB+CFI4sqrvYsVrFPKAWLhm/uhV7QSmK+m/2ch
	 XP4zFh1BF54L1HnjCgGnMzN4MlBpwA82oMrurIwS23AgLmf+FP/wdEEmIXw1bZAKemzfu
	 JxagJSqmRYhr5uKokjTKzqkax5RcG9hpE3ledkluOQyj0zsA4ChJIBj/LvjKoAqUuQVGu
	 E+3FpVh07+aHL2yFEr7Xpl5SXh1KoGyYnUvlOS2VPeVU9aFCIG2CR4SrDvOl/SdffRXQl
	 HXtP2V1K80qXQ06i7qtMywq/e0WOCywxn+80Gb+D/kTLFaCC1mmKIqt9yZufIVsDXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846244;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IBaTHRaQHZSSnn6DOdNwpHBwAG5WqYDhRb0xX+2uhCc=;
	b=THrTiu3B2sOWICzcdzwXoWu5suWw4eUdhOTli/D5SCQTxwc0l7QvzlbMrxJpBNqXulma
	 qewmgGIObXeAeob8giZXVtifUWuWhD77oGLX9ZNit6YZvhJjC7FPkfp7q76W/uLKODiG3
	 U2rvHXqfMm4sWneLhop9WdhamzCbjDoj31y5Q5pcCgb7UuFpM2RA5Fd5TWYOCo7XwB4uL
	 gXAE5U4LJv99orRZw9plrmrgXF6kKnyARMxm4eqsh2Lk/j92rE/wMkL8kZWl4J3CTfdqW
	 3HTgPsj4SaTib3LLkju+7+GJduouZJQH0gyk2XnF7EIJnAJl7Ejkk0OYLCtUtdhlChw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NX3bsZ6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF6D606A32A;
	Wed,  9 Dec 2026 19:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NX3bsZ6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D86A1F00936;
	Wed,  9 Dec 2026 19:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846243;
	bh=IBaTHRaQHZSSnn6DOdNwpHBwAG5WqYDhRb0xX+2uhCc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NX3bsZ6I6AYI25N6mhSrsJOwH5dgk8l6vBb0/aOUoel6nuRjRo2l2le0VoiIK701Y
	 XNNTsYx2r+wWVCtpPW+5+zg3GjV/2bvxuJgwHMOsPLVKe8RQXWjmFCwgBISvPe0/wm
	 rOEWNturGJYLoXCFhTvkX/WC9eFFR4ykpfbDENREWYUj3UgZYszqHzQcHIVAcDIqCc
	 vP/PQoRhnUD1v4NoG46m0LplnD/Y1FDNNnXxxLNHEliTZV9ij/FCPuLOQR9DLIHk4j
	 B2uuH0JpzcHIl4e7gWnsBHvAsYRnZapX3eWZbo1YnB1YzZ9KxtIIleSFkRSlfAp049
	 b1t4/3+V93TPA==
Message-ID: <sashiko-outbox-259573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] crypto: asymmetric_keys/x509 - Test the
 obsolete authorityKeyIdentifier
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Vrachnis" <john.al.vra@gmail.com>, "David Howells" <dhowells@redhat.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Ignat Korchagin" <ignat@linux.win>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
In-Reply-To: <20261209-x509-obsolete-akid-v1-2-508e015502b6@gmail.com>
References: <20261209-x509-obsolete-akid-v1-0-508e015502b6@gmail.com>
 <20261209-x509-obsolete-akid-v1-2-508e015502b6@gmail.com>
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
Date: Wed, 09 Dec 2026 19:57:23 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] crypto: x509_parser_test: self-issued tests fail without
  CONFIG_CRYPTO_SHA256
- [Low] crypto: x509_parser_test: tbs[200] in parse_cert_ext() smaller
  than assert max
- [Low] crypto: x509_parser_test: expect_auth_id1() leaks cert on
  assertion failure
- [Low] crypto: x509_parser_test: unguarded KUNIT_EXPECT_MEMEQ in
  expect_auth_id1()
- [Low] crypto: x509_parser_test: split __free() declaration in
  x509_old_and_new_akid()
--

commit 2c0af3d4f9a5b1f08cadf9bee67f1c3934aeca9b
Author: John Vrachnis <john.al.vra@gmail.com>

crypto: asymmetric_keys/x509 - Test the obsolete authorityKeyIdentifier

This commit extends x509_parser_test.c with KUnit cases covering the
obsolete authorityKeyIdentifier extension (OID 2.5.29.1), including
keyIdentifier extraction, malformed extension handling, and precedence of
the newer 2.5.29.35 extension.

> diff --git a/crypto/asymmetric_keys/x509_parser_test.c b/crypto/asymmetri=
c_keys/x509_parser_test.c
> index c005b6fe68a6b..72c5ec8fbfa8a 100644
> --- a/crypto/asymmetric_keys/x509_parser_test.c
> +++ b/crypto/asymmetric_keys/x509_parser_test.c

[ ... ]

> @@ -70,17 +71,19 @@ static u8 *put_raw(u8 *out, const u8 *val, size_t len)
>  	return out + len;
>  }
> =20
> -static struct x509_certificate *parse_cert(struct kunit *test,
> -					   const u8 *issuer, size_t issuer_len,
> -					   const u8 *subject, size_t subject_len)
> +static struct x509_certificate *parse_cert_ext(struct kunit *test,
> +					       const u8 *issuer, size_t issuer_len,
> +					       const u8 *subject, size_t subject_len,
> +					       const u8 *exts, size_t exts_len)
>  {
>  	/* The parsed certificate keeps pointers into this buffer. */
>  	u8 *cert =3D kunit_kzalloc(test, 256, GFP_KERNEL);
> -	u8 tbs[160], body[256], *p =3D tbs, *q =3D body;
> +	u8 tbs[200], body[256], ext_seq[96], *p =3D tbs, *q =3D body;
> =20
>  	KUNIT_ASSERT_NOT_NULL(test, cert);
>  	/* Keep tbs[] and body[] large enough for the fixed parts plus the name=
s. */
>  	KUNIT_ASSERT_LE(test, issuer_len + subject_len, 64);
> +	KUNIT_ASSERT_LE(test, exts_len, 80);
> =20
>  	p =3D put_raw(p, cert_version, sizeof(cert_version));
>  	p =3D put_raw(p, cert_serial, sizeof(cert_serial));
> @@ -89,6 +92,12 @@ static struct x509_certificate *parse_cert(struct kuni=
t *test,
>  	p =3D put_raw(p, cert_validity, sizeof(cert_validity));
>  	p =3D put_raw(p, subject, subject_len);
>  	p =3D put_raw(p, cert_spki, sizeof(cert_spki));
> +	if (exts_len) {
> +		/* extensions [3] EXPLICIT SEQUENCE OF Extension */
> +		u8 *e =3D put_tlv(ext_seq, 0x30, exts, exts_len);
> +
> +		p =3D put_tlv(p, 0xa3, ext_seq, e - ext_seq);
> +	}

[Severity: Low]
Can parse_cert_ext() overflow tbs[200] while staying within its own
KUNIT_ASSERT_LE() bounds?

The fixed TBSCertificate fields take 79 bytes, so with
issuer_len + subject_len =3D=3D 64 and exts_len =3D=3D 80 (plus 4 bytes of =
TLV
headers), writing the extensions needs 227 bytes in tbs[].  Current test
vectors fit, but sizing tbs[] to at least 227 bytes or tightening the
combined bound would keep the assertions consistent.

[ ... ]

> +static void expect_auth_id1(struct kunit *test, struct x509_certificate =
*cert,
> +			    const u8 *kid, size_t kid_len)
> +{
> +	const struct asymmetric_key_id *id;
> +
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cert);
> +	id =3D cert->sig->auth_ids[1];
> +	KUNIT_ASSERT_NOT_NULL(test, id);

[Severity: Low]
Does KUNIT_ASSERT_NOT_NULL(test, id) leak cert when auth_ids[1] is NULL?

A failing KUNIT_ASSERT_*() aborts the test kthread via kthread_exit()
without unwinding stack frames, so the caller's
__free(x509_free_certificate) cleanup never runs.  Using
KUNIT_EXPECT_NOT_NULL() with an early return would let the caller free
cert on failure.

> +	KUNIT_EXPECT_EQ(test, id->len, kid_len);
> +	KUNIT_EXPECT_MEMEQ(test, id->data, kid, kid_len);
> +	KUNIT_EXPECT_FALSE(test, cert->self_signed);
> +}

[Severity: Low]
Can KUNIT_EXPECT_MEMEQ() read past the end of id->data if id->len is
shorter than kid_len?

KUNIT_EXPECT_EQ() does not stop execution on a length mismatch, and
asymmetric_key_generate_id() allocates id->data with exact size id->len.
Guarding KUNIT_EXPECT_MEMEQ() with if (id->len =3D=3D kid_len) avoids a slab
out-of-bounds read during a failing test.

> +static void x509_self_issued_no_akid(struct kunit *test)
> +{
> +	struct x509_certificate *cert __free(x509_free_certificate) =3D
> +		parse_cert(test, name_cn, sizeof(name_cn),
> +			   name_cn, sizeof(name_cn));
> +
> +	KUNIT_EXPECT_TRUE(test, IS_ERR(cert));
> +}

[ ... ]

> +/* A malformed obsolete AKID is ignored, so this fails like the control.=
 */
> +static void x509_old_akid_bad_len(struct kunit *test)
> +{
> +	struct x509_certificate *cert __free(x509_free_certificate) =3D
> +		parse_cert_ext(test, name_cn, sizeof(name_cn),
> +			       name_cn, sizeof(name_cn),
> +			       ext_old_akid_bad_len,
> +			       sizeof(ext_old_akid_bad_len));
> +
> +	KUNIT_EXPECT_TRUE(test, IS_ERR(cert));
> +}

[Severity: Medium]
Do x509_self_issued_no_akid() and x509_old_akid_bad_len() fail when
CONFIG_CRYPTO_SHA256 is disabled or built as a module while the test is
built in?

CONFIG_X509_PARSER_KUNIT_TEST only depends on KUNIT &&
X509_CERTIFICATE_PARSER, which does not select CONFIG_CRYPTO_SHA256.
When the sha256 shash is unavailable, x509_get_sig_params() sets
cert->unsupported_sig and returns 0.

x509_check_for_self_signed() then skips verification and returns 0, so
x509_cert_parse() succeeds instead of failing.  Depending on or selecting
CRYPTO_SHA256 in Kconfig would prevent these failures.

Separately, checking only IS_ERR(cert) in x509_old_akid_bad_len() cannot
distinguish ignoring the malformed extension from rejecting the
certificate outright.  Using distinct Issuer and Subject names and
checking that parsing succeeds with cert->sig->auth_ids[1] =3D=3D NULL would
test that directly.

> +/* With both forms present, 2.5.29.35 wins whichever comes first. */
> +static void x509_old_and_new_akid(struct kunit *test)
> +{
> +	u8 exts[sizeof(ext_old_akid) + sizeof(ext_new_akid)];
> +	int i;
> +
> +	for (i =3D 0; i < 2; i++) {
> +		struct x509_certificate *cert __free(x509_free_certificate) =3D NULL;
> +
> +		if (i =3D=3D 0) {
> +			memcpy(exts, ext_old_akid, sizeof(ext_old_akid));
> +			memcpy(exts + sizeof(ext_old_akid), ext_new_akid,
> +			       sizeof(ext_new_akid));
> +		} else {
> +			memcpy(exts, ext_new_akid, sizeof(ext_new_akid));
> +			memcpy(exts + sizeof(ext_new_akid), ext_old_akid,
> +			       sizeof(ext_old_akid));
> +		}
> +		cert =3D parse_cert_ext(test, name_cn, sizeof(name_cn),
> +				      name_cn, sizeof(name_cn),
> +				      exts, sizeof(exts));
> +		expect_auth_id1(test, cert, kid_new, sizeof(kid_new));
> +	}
> +}

[Severity: Low]
This isn't a bug, but per the Cleanup API conventions, cert can be
defined and initialized directly at the parse_cert_ext() call rather than
declared as NULL at the top of the loop body.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-x509-obsol=
ete-akid-v1-0-508e015502b6@gmail.com?part=3D2
