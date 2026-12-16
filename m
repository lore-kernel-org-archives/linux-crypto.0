Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458359;
	b=J2gAqw2/alBKcgINiU9TVqWBvEKfxqT/YK84YgFA4fpD1v3kxKi4E63C/qNs3RXVa5CT
	 2BG9MTnVna+CI+nXSFoC/Hj9dWDOCIVcFyrXrlXt6fap/GmaGeNtjN+c2flC+JMFfEI5D
	 1ONdpBzlZfzGvPzU83GLJ4H5K/r06CHzwBMNUy4uBW/y9NEEOfZDpkvJ7F9jEPsEzUQNY
	 6zJTkfd1zZwfCAs7U6Bwpp2e+tS+3GBahwr1MvyYbmnf0ZOnNjLE6XSQFfGiKow60DbFi
	 P8NGFvsizTIeCfaxRWaB6AcDSyKPJnBaLOUVzYuSeL4Q+jGvCzaQRvSI0M8XzOcZA3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WZPZ4vytFw3n7GBK4E6xutaiHRUiLXfRsXskFUYSgU4=;
	b=4EjTblVxMhEi0NqnZ7koZ4oCCJDJ3pfFWVv8SB7iC7vdVenZBq577M0ZKQspdG/yrN/V
	 /Giv8MLpSlElLNG+hxVqdd1QKZQuDKsrkHO7DXDHLu0hdfTSiJke7Ju8rY8AObKRPiN4/
	 6J7yhXPpk0xXGmcN8cUdY+Yny1i2N5XyyX+78EXgdHVwUks0xSxT0TXiJ0REk+WJFXsNS
	 SQcOygGdCC4RJkiTE9cLkv5vYyqdk0+wRFEABSZm/2SYXzkw4WdDomJh9WZut0ydu9qiu
	 ua65J5S+r3nnMhiEYIA1H5xhYQFb73D6z6+auzEDqM6qLM0L0ffBk9vsDIgMqasLVJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEDMDTUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8DA606A33D;
	Wed, 16 Dec 2026 21:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEDMDTUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753161F01562;
	Wed, 16 Dec 2026 21:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458358;
	bh=WZPZ4vytFw3n7GBK4E6xutaiHRUiLXfRsXskFUYSgU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEDMDTUEI0EwL0A/gQ9bV9SSp8ryBvrQq+k98XMXjpFGLgsXRkeQJIHhYDFR5O1Eh
	 YYEOUcAh/mILAlOpnJpsEZ2wYiv6dNYhSMRXgDhqcE+dAXq5f8SKLjIuGxLzxpdA0z
	 oKAWCOvD76aB/s8F3Cwnu8yJI78aHOKDDzLOVmPpaCbjGKKtglOt0wsTO4NCnsnXt0
	 KIM/EEJpguICu41jH5gDTtB1QLzoAVOI8/yaITpUZvOqd5wKd/r60fuBgZQJs0XS1V
	 lfPrBP7BruL9xU4TyqCcgxqqVtXTZ9j+99mQvg3ZQfjRkASoENI+m5FU+z5ImX5iEw
	 BleX1885KmrhQ==
Message-ID: <sashiko-outbox-274075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 33/37] KEYS: trusted: Support signed TPMKey policies
 with PolicyAuthorize
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 A. Donenfeld" <Jason@zx2c4.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Randy Dunlap" <rdunlap@infradead.org>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "sigma star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit
 Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261216210111.2704474-34-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-34-jarkko@kernel.org>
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
Date: Wed, 16 Dec 2026 21:59:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] keys: tpm2_policy_try_paths() selects non-unseal
  PolicyCommandCode branch
- [Medium] keys: PolicyAuthorize uses signer->alg instead of
  policy->hash_alg for aHash
--

commit a5badc6ef213a019c125271ae1fc19cb52f15550
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Support signed TPMKey policies with PolicyAuthorize

This commit adds support for signed TPMKey policies using
TPM2_PolicyAuthorize, verifying the signer and approved policy digests
before loading the signing key and authorizing matching branches in the
TPM.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#sect=
ion-5
Link: https://lore.kernel.org/r/20240524130459.21510-7-James.Bottomley@Hans=
enPartnership.com

> diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.c b/security/=
keys/trusted-keys/trusted_tpm2_policy.c
> index c6c27992b7648..7b31f0af80fce 100644
> --- a/security/keys/trusted-keys/trusted_tpm2_policy.c
> +++ b/security/keys/trusted-keys/trusted_tpm2_policy.c

[ ... ]

> @@ -326,15 +426,107 @@ static bool tpm2_policy_mismatch(u32 code, int rc)

[ ... ]

> +static int tpm2_policy_authorize(struct tpm_chip *chip,
> +				 const struct tpm2_policy *policy, u32 handle,
> +				 u32 key, unsigned int n)
> +{
> +	const struct tpm2_policy_cmd *sig =3D &policy->cmds[policy->end[n + 1] =
- 1];
> +	const struct tpm2_policy_signer *signer =3D policy->signer;
> +	const u8 *approved =3D signer->approved[signer->digest_index[n]];
> +	const size_t header =3D offsetof(struct tpm2_verified_ticket, digest);
> +	const u8 *ref =3D policy->cmds[0].params + signer->pub_len;
> +	u16 size =3D tcg_hash_digestsize(signer->alg);
> +	struct tpm_buf *buf =3D tpm_chip_buf(chip);
> +	struct tpm2_verified_ticket ticket;
> +	u16 name_len =3D sizeof(u16) + size;
> +	u8 digest[TPM2_MAX_DIGEST_SIZE];
> +	union tcg_hash_ctx hash;
> +	u16 len;
> +	int rc;
> +
> +	tpm2_policy_hash_ref(policy, &hash, signer->alg, approved, digest);
> +
> +	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_VERIFY_SIGNATURE);
> +	tpm_buf_append_u32(buf, key);
> +	tpm_buf_append_u16(buf, size);
> +	tpm_buf_append(buf, digest, size);

[Severity: Medium]
Should aHash here use policy->hash_alg instead of signer->alg?

Per TPM 2.0 Part 3 Section 23.16 (TPM2_PolicyAuthorize), the TPM checks
the verification ticket against H_{session->authHashAlg}(approvedPolicy ||
policyRef), where session->authHashAlg is policy->hash_alg.  signer->alg
is the signing key's nameAlg, which only determines signer->name.

When signer->alg differs from policy->hash_alg (for example, an ECDSA
P-384 signing key authorizing a SHA-256 sealed key), tpm2_policy_signed()
rejects a valid signed policy with -EINVAL, and hashing with signer->alg
here produces a ticket that TPM2_CC_POLICY_AUTHORIZE rejects.

tpm2_policy_signed() should validate the signature hash algorithm against
policy->hash_alg, and tpm2_policy_authorize() should hash with
policy->hash_alg and pass policy->digest_size to TPM2_CC_VERIFY_SIGNATURE,
using tcg_hash_digestsize(signer->alg) only for name_len.

[ ... ]

> @@ -349,12 +541,26 @@ static int tpm2_policy_try_paths(struct tpm_chip *c=
hip,
>  			rc =3D tpm2_policy_assert(chip, policy, handle, cmd);
>  			if (tpm2_policy_mismatch(cmd->code, rc))
>  				break;
> +			if (rc)
> +				goto out_flush;
> +		}
> +		if (i !=3D end)
> +			continue;
> +		if (!authorize)
> +			break;
> +		if (!key) {
> +			rc =3D tpm2_policy_load_signer(chip, policy, &key);
>  			if (rc)
>  				return rc;
>  		}
> -		if (i =3D=3D end)
> +		rc =3D tpm2_policy_authorize(chip, policy, handle, key, n);
> +		if (rc <=3D 0 || tpm2_rc_value(rc) !=3D TPM2_RC_SIGNATURE)
>  			break;
>  	}

[Severity: Medium]
Can tpm2_policy_try_paths() select a signed branch bound to a command
other than TPM2_CC_UNSEAL and skip later unseal branches?

tpm2_policy_path() now allows TPM2_CC_POLICY_COMMAND_CODE in signed
branches, and tpm2_policy_step() accepts any 32-bit command code.  In the
TPM, TPM2_PolicyCommandCode succeeds for any valid command code and only
enforces it later.

If a validly signed branch for another command (such as TPM2_CC_DUPLICATE)
precedes an unseal branch, tpm2_policy_authorize() succeeds and breaks out
of the loop.  tpm2_unseal_cmd() then fails with TPM2_RC_POLICY_CC without
trying the remaining branches.

Treating a TPM2_CC_POLICY_COMMAND_CODE operand other than TPM2_CC_UNSEAL
as a branch mismatch in tpm2_policy_try_paths() would let later branches
run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210111.2704=
474-1-jarkko@kernel.org?part=3D33
