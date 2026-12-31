Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703110;
	b=eHm4XZJEpLyElSvazt4YeH5k7j58JE/TCFpBlJf4ZHjmD0Z0juDz7TLokpfrdEax3FtC
	 jWPnwgNubUw098VgMGjN2g0rBuNXGr5DIrmd1Bh/5Ah0KU06+dbD/48Bhpfz0MKf9haMe
	 6F4mJ3su+0gRoFIP2CNBKQH2MTKxIIkJk5dcs6dJ0Obe6uUH4NrXj506lm94sO74aAtDM
	 mLT0q6RP8tardxsbZWBel2Mo8hlIkO2M9Mx0BCeCfZ3ZuddoYvjIe70TxuHaIfm1CzCn9
	 reeh2uuFhPnRcraeKTxXNuJUC5wj1NoAED7EeqXxy5jqSt8L5loOKjaWd1xkuRwqvZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IK9/FVT6Lm+OTNkL5agM5IFyEuWZedTn8jEsX061ktI=;
	b=ibeEMt1LmQ/F0cTiqGqxKUanQfYp8KEi3z43ZSGJKqYaPAgcxq4k0Mpsxr0vXwS7dfFf
	 Jv0VfMBu7KILoA6XPXbRoORA5Ki1epYotiC5IBqe8QJJBQOk/N1QytNBasQKrDPf6ub6U
	 QwVZkbVhxLR9/SUo8S6Qxkokg+2qhF4dzpEtujQitodRpYgp1q87hgIatHX1efIFkVNte
	 63oTN3XzKLyDsnLhM3vrzrWs2AFJnuMyg2YnBg08PwRBPd8tv7lwfKPo4EwNlazdARgkZ
	 Nq3sB/8+kYi+9lRrR1fMh4VIK7Z0bPxSEOBG6iQDEaZ8lwWgtKx06XQzgVBwzp+v70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWMOVe0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4723606A686;
	Thu, 31 Dec 2026 07:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWMOVe0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23FFF1F000DA;
	Thu, 31 Dec 2026 07:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703109;
	bh=IK9/FVT6Lm+OTNkL5agM5IFyEuWZedTn8jEsX061ktI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YWMOVe0znbZTJO+ZmkE+bWmdojvJw4J+3ve7Bo1xFbxvUeRSSBPiqiQ39C6R9KNht
	 mOj896sB/y4xbZKWzQFcv9x6JgV4IPteMZIboXmyR/6X2ZvQpxtMyS6jLPg01FRAb1
	 3UE8XEf634BuBpiWEBuSGTOp8/0LB8c0a/WAECtsIkmQmE634fa5OcUFlAvwYKp2DR
	 QIByitvtKMqVvj0JsD7F1vS1qOehdk5BjOH9AfmtVbWzN0F07mSW7nP3FKBxoBgUOg
	 YFVN+aVcCNx5NlHPBjUP8UBkQ1A+ppBcMGq7MQgUZwaOKnD6zgHL6g5pUgBVg0a779
	 gDaR3VUipYQKw==
Message-ID: <sashiko-outbox-293686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pkcs7, public_key: Reject empty digests and
 unsupported X.509 sigs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Sheng" <wirsbf@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Lukas
 Wunner" <lukas@wunner.de>, "Ignat Korchagin" <ignat@linux.win>, "David
 Howells" <dhowells@redhat.com>, "David S . Miller" <davem@davemloft.net>
Cc: "Stefan Berger" <stefanb@linux.ibm.com>, linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261231073434.3134071-3-wirsbf@gmail.com>
References: <20261231073434.3134071-1-wirsbf@gmail.com>
 <20261231073434.3134071-3-wirsbf@gmail.com>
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
Date: Thu, 31 Dec 2026 07:45:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pkcs7, public_key: incorrect second Fixes trailer commit
  reference
--

commit 7a60861a3e555d79fa289a70e4c6ce733bb798ee
Author: Li Sheng <wirsbf@gmail.com>

> pkcs7, public_key: Reject empty digests and unsupported X.509 sigs
>
> When x509_get_sig_params() fails to allocate a signature hash algorithm
> with -ENOENT, it sets cert->unsupported_sig =3D true and returns 0, leavi=
ng
> cert->sig->m =3D=3D NULL and cert->sig->m_size =3D=3D 0.
>
> Three gaps in PKCS#7 and asymmetric public-key verification allow such an
> empty digest to reach the underlying signature verification algorithm:
>
> 1. In pkcs7_verify_sig_chain(), the x509->unsupported_sig check is placed
>    inside if (x509->self_signed). Because x509_check_for_self_signed()
>    skips setting cert->self_signed when cert->unsupported_sig is set,
>    that check is unreachable, and non-self-signed certificates with an
>    unsupported signature algorithm are not pruned.
> 2. In pkcs7_validate_trust_one(), last->unsupported_sig is not checked
>    before invoking verify_signature() on last->sig against the trust
>    keyring.
> 3. In public_key_verify_signature(), a NULL sig->m with non-zero
>    sig->m_size is not rejected, and an empty digest is not rejected when
>    !sig->algo_takes_data and a non-"none" hash algorithm is specified.
>
> Fix all three sites:
> - Prune any X.509 certificate with x509->unsupported_sig in
>   pkcs7_verify_sig_chain() before checking x509->self_signed, preserving
>   direct trust matching of certificates already in the trust keyring.
> - Skip verifying last->sig against the trust keyring when
>   last->unsupported_sig is set in pkcs7_validate_trust_one().
> - Reject (!sig->m && sig->m_size) unconditionally, and reject
>   (!sig->m || !sig->m_size) when !sig->algo_takes_data and sig->hash_algo
>   is set to a hash other than "none", preserving empty-message
>   verification for raw ML-DSA and unprefixed RSASSA-PKCS1-v1_5.
>
> This issue was identified with AI-assisted code review and verified by
> the author in a KVM guest using both keyctl(KEYCTL_PKEY_VERIFY) and
> PKCS#7 module signature verification tests.
>
> Fixes: 6c2dc5ae4ab7 ("X.509: Extract signature digest and make self-signe=
d cert checks earlier")
> Fixes: 00d60fd3b932 ("KEYS: Provide keyctls to drive the new key type ops=
 for asymmetric keys [ver #2]")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>

[Severity: Low]
Should the second Fixes tag cite 82f94f24475c ("KEYS: Provide software publ=
ic
key query function [ver #2]") instead of 00d60fd3b932 ("KEYS: Provide keyct=
ls
to drive the new key type ops for asymmetric keys [ver #2]")?

Commit 00d60fd3b932 ("KEYS: Provide keyctls to drive the new key type ops f=
or
asymmetric keys [ver #2]") only added keyctl plumbing under security/keys/ =
and
did not touch crypto/asymmetric_keys/public_key.c, where
public_key_verify_signature() still rejected NULL digests.  Commit
82f94f24475c ("KEYS: Provide software public key query function [ver #2]")
removed that NULL digest check and wired up public_key_subtype.query:

  Fixes: 82f94f24475c ("KEYS: Provide software public key query function [v=
er #2]")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073434.3134=
071-1-wirsbf@gmail.com?part=3D2
