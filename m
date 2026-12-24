Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122267;
	b=SF7rSi2Nn03jQj7VCDXdlC/GI9RBZkSBR9LmSZt1sOX+dnCCKXDFycCjcEYGtkn0Mbxj
	 93BZkWueSkN+l4/3uLVUooGhFgBuzhPJbPBZt33p5+/OWydwV1yp/6HJiLRqJ6b8TZBjy
	 ATcDzDqG56bAPWCfrZ0hgjP8NaFFBJ3vrz1+mVz1fcT5jSiJQB8C1NctZBl7sv+zyIzBS
	 BB81DfAMYqiInzLivrZ6XwHfmbA9Vc40AjJjAkuLl5mt9dFyzspzipZlsn5zXe/ZZmP5p
	 VWIb6/dGxF20qwS7dBwsUpQtPnPhtp420saQw4MAr7w4QuWIlLh5PElcHoAoGk7zrNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122267;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XSCdY0LBRDIYJN1Nn7+U5JjzLJEsD6SdI5ieK6DGGLA=;
	b=nbigK9ECV2zNRt+0VQGIzz3vn5Qd9NTOmjrMua8aJUEhBQaXxNn5VvLfH6GMRrD30iGD
	 ZmwOHz4TcdsIJWoyaOittZSeYLVFz6WPtm+QAAErTv1sAyMfvstCT8aHFtHkUYvu0wLkt
	 ORi/YjhYJeYgMEgdldTaXru9GW7e5Nm4YuF5u2Mfa7DIPoUyE6IDQm4vJPee4z7I4vye1
	 UnC/gAVnBFqQy4VFqMssroch+3sG7HPNA2kIP99xm4f6S1T+4CWo85OoknC84OvpY+2Kg
	 BMQsss6xOWqMDScPzY8A/CTxjQqd+eiz6Ctzq3yjhfanC1p/zVtogsCJPg4BGMSiC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=AdpqADfS;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C749606A31F;
	Thu, 24 Dec 2026 14:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C749606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=AdpqADfS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798122263; x=1798381463;
	bh=XSCdY0LBRDIYJN1Nn7+U5JjzLJEsD6SdI5ieK6DGGLA=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=AdpqADfS6wrkZ4NAzWafGaBwlD7aylUAnJ7z260geqqgwHzy7fMTfKjSpFsRPnGSr
	 Dz3U4SpVoGK6tYSzIFg8VRGcm1qewW9qXWC/bfGLl2VVCVtjquM1UP4y3G25sMgVyG
	 IsT7+ehi0ijKGJM+gN2RLeNQG2z7qFPyRtnqUk+y6GkQ32piTY4pHgpTPuFahmWW5x
	 Mb7DkU+c3dkE6TGRz2OXXyvfEjT38mmog8bbLDxJ71XWAYRmIzKpWaq991YS4buOaB
	 cQbK6PQbOP9aHJNNFMaFWGI0ZcIRn4gE10uPuqp0lBsZFn04pyEfpajW+nBqDS1EKz
	 BlGTnGsBVv1fw==
Date: Thu, 24 Dec 2026 14:24:17 +0000
To: David Howells <dhowells@redhat.com>, Mimi Zohar <zohar@linux.ibm.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 0/2] pkcs7/ima: Fix ML-DSA modsign blacklist fail-open and digest export
Message-ID: <20261224142355.3088919-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 8d74bb7752b8f065149a68de30c95509580c20f6
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

Commit f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
digestion it wants itself") repurposed sinfo->sig->m from "digest of the
content" to "data to be verified" for signature algorithms that digest
the data themselves, such as ML-DSA.  pkcs7_get_digest() still assumed
the old meaning, which breaks it for ML-DSA modsigns in two
complementary ways:

  1. With authenticatedAttrs, it returns the re-tagged signedAttrs blob
     instead of the content digest (patch 1).

  2. Without authenticatedAttrs, it returns -EINVAL.
     ima_collect_modsig() ignores the return code, so
     ima_check_blacklist() calls is_binary_blacklisted(NULL, 0) and
     hash-based revocation fails open: a module whose file hash is on
     the system blacklist passes the check (patch 2).

The patches are independent: each fixes one of the two cases and neither
depends on the other to apply or to help.  Together they cover both
failure modes -- with patch 1, the signedAttrs case stops reaching the
fallback in patch 2 at all; with patch 2, the no-attrs case is checked
even though patch 1 cannot produce a digest there.  They can also be
routed separately -- patch 1 through keyrings/crypto, patch 2 through
integrity.

Base-commit: 86d355d34e65

 crypto/asymmetric_keys/pkcs7_verify.c | 16 ++++++++++++++--
 security/integrity/ima/ima_appraise.c | 11 +++++++++++
 2 files changed, 25 insertions(+), 2 deletions(-)

--=20
2.51.2

