Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882473;
	b=UUomLzie+6FA4OyZRlhbB8ZDse6BeDYjkM+IqiacOEWE8Hj1rSZoHIRjEm3gSKL3anU/
	 B8dk+RI3Jn49k5pZCHozWytFwGxR9Q+FvTaAt6VAWnbpkPrkCJdvJjZItfaClx02yCgFg
	 0gTclHw5eVCu1HFuWX3BVLWzLLgO27e3bCfw+0jQ4Z/3VJ0UyF3XziqtMeFKTH6MNn02Q
	 V+9dA7oPmVXLHsLVCvgIwrLDP68XNdT0QA03Oeya2JmD/wOwUQoJef07gKkv4Iq93COOK
	 y6gXlOGIEWO8/vb+mmzQkBVxUTJOUpPVn/9/82Ueqz4Rzxc6/qIeANHB7S1kmk4CY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RMxvUpfu/ASCqdGon9KL2bVdHa+jN/liMXy4FoB3B3w=;
	b=SzZazYMhfAn6I3TEP4mMumr2hsaOqhuvwM8FufReEsK19R1bo2H5S2dAdzT8YIhdvS+b
	 7X32AUO5SwzIe01jMjf0CCbxGjZUfT6NioTLQjEHBC3AZS00RkV0VD/x4LCamejFyLmNu
	 3lDwAVnvnR1bvtkjXiFrYt6Jrrbr1uS4tgOL2JBAJvTGQYaXVCHWER1I1Z4ql8XVIgDSQ
	 uFUimxfNX+E4IotIJOzvNIrSKsPLuGwJ8TFTAOsqJ1eFdHS+CaZBhAccfKvGTRARKKjqK
	 f6xgZqMJ7JoHamP/q5jH99MZjCC30StAyshMbOx2Vo49w1rrzeZP8E0HQlL6YwLI/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8V8lszP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17E8606A31F;
	Sat,  2 Jan 2027 09:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8V8lszP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033101F000C4;
	Sat,  2 Jan 2027 09:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798882473;
	bh=RMxvUpfu/ASCqdGon9KL2bVdHa+jN/liMXy4FoB3B3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K8V8lszP5glkSZax+DyDBd9xdKw4dSFP3+LKWo8ODxiGn4ZWA0G12wu7WqWX/7BF9
	 2XZbVxta2NxMrVbcg7KZPtDS3xWriUYTAh+Y7P2E9pCMPj1dJcPSwY92swg0DLbUPS
	 fyQjlStaTdF4NjYVoSo/e2sSEKShsTGcRBCEjahhya9BOQvy4CYs3jrRUO1whvf08d
	 csuDaGKCy+XF1UVO/Slf7r4Ud0jYao8O/TVIFnRgu8UnuRB05qrNDxmWG+LsQ3zHXn
	 UGY83KMNmU7hnxcRHMD7REXiOal4FXWSa2bSLY0xzlKfyFl77k5BlBD4LbCdGvA8Yz
	 /6Jx5O9kX9ldg==
Message-ID: <sashiko-outbox-295286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pkcs7: Add KUnit tests for pkcs7_get_digest()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriel Rondon" <grondon@gmail.com>, "David Howells" <dhowells@redhat.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Ignat Korchagin" <ignat@linux.win>
Cc: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
In-Reply-To: <20270102092508.57830-1-grondon@gmail.com>
References: <20270101162336.93537-1-rc4d5a@protonmail.com>
 <20270102092508.57830-1-grondon@gmail.com>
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
Date: Sat, 02 Jan 2027 09:34:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pkcs7: pkcs7_get_digest_mldsa_authattrs() fails
  unconditionally without fix
--

commit d712ff7a218457f0469bb6ae9912c4dfb786c503
Author: Gabriel Rondon <grondon@gmail.com>

pkcs7: Add KUnit tests for pkcs7_get_digest()

This commit adds KUnit tests for pkcs7_get_digest() covering detached
ML-DSA-44 and ECDSA PKCS#7 messages with and without authenticated
attributes, enabled via CONFIG_PKCS7_KUNIT_TEST.

> diff --git a/crypto/asymmetric_keys/pkcs7_test.c b/crypto/asymmetric_keys=
/pkcs7_test.c
> new file mode 100644
> index 0000000000000..c04650c7a94e6
> --- /dev/null
> +++ b/crypto/asymmetric_keys/pkcs7_test.c

[ ... ]

> +static void pkcs7_test_expect_content_digest(struct kunit *test,
> +					     const u8 *msg, size_t msg_len)
> +{
> +	struct pkcs7_message *pkcs7 =3D pkcs7_test_parse(test, msg, msg_len);
> +	enum hash_algo algo =3D HASH_ALGO__LAST;
> +	u8 expected[SHA256_DIGEST_SIZE];
> +	const u8 *digest =3D NULL;
> +	u32 len =3D 0;
> +
> +	sha256(pkcs7_test_data, sizeof(pkcs7_test_data) - 1, expected);
> +
> +	KUNIT_ASSERT_EQ(test, pkcs7_get_digest(pkcs7, &digest, &len, &algo), 0);
> +	KUNIT_EXPECT_EQ(test, algo, HASH_ALGO_SHA256);
> +	KUNIT_ASSERT_EQ(test, len, SHA256_DIGEST_SIZE);
> +	KUNIT_EXPECT_MEMEQ(test, digest, expected, SHA256_DIGEST_SIZE);
> +}
> +
> +/*
> + * ML-DSA signs the authenticatedAttrs themselves, but the caller must s=
till get
> + * the digest of the content.
> + */
> +static void pkcs7_get_digest_mldsa_authattrs(struct kunit *test)
> +{
> +	pkcs7_test_expect_content_digest(test, pkcs7_mldsa44_authattrs,
> +					 sizeof(pkcs7_mldsa44_authattrs));
> +}

[Severity: Medium]
Does pkcs7_get_digest_mldsa_authattrs() fail unconditionally on this tree?

When sig->algo_takes_data is true for ML-DSA-44, pkcs7_digest() overwrites
sig->m with the 107-byte DER authenticatedAttributes SET and sets
sig->m_size to sinfo->authattrs_len while keeping sig->m_free true.
pkcs7_get_digest() then returns those 107 bytes, failing the
KUNIT_ASSERT_EQ(test, len, SHA256_DIGEST_SIZE) check.

Because CONFIG_PKCS7_KUNIT_TEST defaults to KUNIT_ALL_TESTS, merging this
commit without the prerequisite fix to pkcs7_get_digest() breaks KUnit
runs out of the box and during git bisect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102092508.5783=
0-1-grondon@gmail.com?part=3D1
