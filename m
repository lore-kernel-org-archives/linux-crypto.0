Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632898;
	b=34AOf9DJ67H0JyggkjbR1p+nfTfDuyOREzTn29L4EN5i76+4kLMS5pEbS/Xjq2W38Kaj
	 1TQLZuAvgEPGQls0n6zeLADMA0L8rQv4qB2ViMGmnyPntELFSjcVAmHwbEcSRGWMTl7aZ
	 u5TxHCfnShuX/xZGl+zPzs2SF95hMy+lCE0wFDs8fSB1FrFLYopCrJwljAyvhB6Rr67oF
	 VxnhjIF4wtB1XRkU/IWDGhWt+sp/VZNBRNakmCBe8h5FBNBjPMXkBqOjiWmWcELpzam2/
	 KlPuZDP/vUpFqSQHr9jfCVGr34qs8XHX0aNOd2obFOz74IXCZUhdJJUnONSGuO1zyiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632898;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ePr9CctFHjsLlbcJf6mMdXjAM7p32QrlkGBxIJDslEk=;
	b=fLy2H3hYv+NTBZ1DBK1QxXuCxsPT5L69a/dR2wNI9hjiPVJX+C+x9k+7tZ07UrUfin6w
	 c4diVX9NzaeyemxVwtL9cH0X01ocGS/tovSkHhREiGtEF9xNcO8Sigbi8/Mkawwl5wnPk
	 Ze5XKTgGGr/StdmXoGAimtCq/UePATobyR19MY+SFGhQ0n6JBR9LFS8KVAyhEqOHBFam/
	 XBJ36fXLtzIhvL5DTuebi+hvacV5OqSjTo3QgQdUx8Ta5wpOi8Sknp9Luo0HtWbJbxZFV
	 Pr/gBxpeVxNwwDeJkLEB/j7wDhAzI+ecWuHNiLoJRFkQwgKvDUaqnDT05Qw6IYc+o6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=x90vuaf2;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB43606A330;
	Mon,  7 Dec 2026 08:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB43606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=x90vuaf2
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ePr9CctFHjsLlbcJf6mMdXjAM7p32QrlkGBxIJDslEk=;
	b=x90vuaf2d5UhTfO5iLfDrYCeIo7TExemDXGwr+6JD+MORHOxA4B/ewk/gAd7jigdjf+3Xe5h1
	65+OWrf1ylsXgWUMPBGJP3KurQKXupj2aVZZPNCZiU8yBr/xBNLxR6mOG1UysFcrNMD/m+iYuWb
	7zUiJis0XT4Ktl5jYhhT5ls=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jjbCk5jb7znTWt;
	Mon,  7 Dec 2026 16:40:50 +0800 (CST)
Received: from whupemk300004.china.huawei.com (unknown [7.152.185.168])
	by mail.maildlp.com (Postfix) with ESMTPS id D2F9E40563;
	Mon,  7 Dec 2026 16:41:32 +0800 (CST)
Received: from huawei.com (10.67.174.33) by whupemk300004.china.huawei.com
 (7.152.185.168) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 16:41:31 +0800
From: Gu Bowen <gubowen5@huawei.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller"
	<davem@davemloft.net>, David Howells <dhowells@redhat.com>, Lukas Wunner
	<lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	<linux-crypto@vger.kernel.org>, <keyrings@vger.kernel.org>
CC: Stefan Berger <stefanb@linux.ibm.com>, Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin
	<dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>,
	Tianjia Zhang <tianjia.zhang@linux.alibaba.com>,
	<linux-kernel@vger.kernel.org>, Lu Jialin <lujialin4@huawei.com>
Subject: [PATCH RFC 0/3] Resurrect SM2 on the crypto_sig API
Date: Mon, 7 Dec 2026 16:58:21 +0800
Message-ID: <20261207085825.2864756-1-gubowen5@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk300004.china.huawei.com (7.152.185.168)

SM2 (GM/T 0003) was removed in commit 46b3ff73afc8 ("crypto: sm2 -
Remove sm2 algorithm") for never integrating properly with
asymmetric_keys: the SM2 digest is computed over ZA || M, where ZA
binds the public key and the user ID, and that did not fit the
akcipher-based verification flow in which the caller had to
precompute the digest.

The signature stack has changed shape since then: crypto_sig passes
the signature and the digest as separate arguments, and a "data
signature" algorithm (ML-DSA today) may receive the raw message and
do its own digestion.  That removes the architectural obstacle quoted
in the removal commit, so this series resurrects SM2 as a
data-signature sig_alg: the driver computes ZA and e = SM3(ZA || m)
internally, from the public key it has already validated, and no
asymmetric_keys caller carries SM2 special cases any more.

The core is rebuilt on crypto/ecc.c instead of MPILIB, following the
ECDSA model, and adds the public-key validation (on-curve and group
order) that the MPI version never performed.

Testing on an x86_64 VM:

- boot-time crypto self-tests over a fresh set of vectors generated
  with OpenSSL, including a negative vector with a tampered
  signature byte;
- SM2 certificate loading through keyctl: a self-signed level-1 CA,
  a level-2 certificate verified against it through keyring
  restriction (exercising ZA, SM3, ecc_point_mult_shamir() and
  ecc_is_pubkey_valid_full()), and a tampered level-2 rejected;
- keyctl KEYCTL_PKEY_VERIFY over a raw 100-byte message via
  enc=raw hash=none, plus its tampered-signature negative case.

Scope notes:

- pkcs7_get_digest() explicitly refuses data-signature algorithms:
  their intermediate buffer holds the authenticated-attribute blob,
  with an attacker-controlled length, so it must not be handed to
  the IMA measurement templates.  For SM2 modsig, as for ML-DSA
  modsig today, this has two consequences: a template using the
  d-modsig field loses the whole measurement entry, and
  ima_check_blacklist() finds no modsig digest to check and
  silently skips the blacklist keyring check (the xattr-digsig
  path checks the IMA-collected file hash instead).  Signatures
  themselves verify, and templates without d-modsig are
  unaffected; the blacklist gap is raised as an open question
  below;
- IMA/EVM xattr signatures (digsig_asymmetric) are deliberately not
  wired up: those signatures are made over the file digest and a
  data-signature algorithm digests whatever it is handed, so the
  semantics need an IMA-side decision first.  ML-DSA is not wired up
  there either.  Module-style appended signatures (modsig) verify:
  the signature is taken over the file content;
- SM2 PKCS#7 signatures with authenticated attributes (dm-verity
  root hash signing, IPE policy signing, the BPF pkcs7 kfunc)
  verify through the generic entry points as well; those paths
  use the sm3 shash via the generic stack, so sm3 should be
  built in where they are enforced.

Open questions for the RFC:

- While wiring up keyctl I noticed that ML-DSA registers no
  digest_size callback, which software_key_query() dereferences
  unconditionally -- looks like a NULL deref on KEYCTL_PKEY_QUERY
  for ML-DSA keys; happy to send a separate fix.
- The blacklist gap above: ima_check_blacklist() relies on the
  modsig carrying an intermediate digest, which data-signature
  algorithms do not provide (ML-DSA is affected today as well).
  A fix could either report a kernel-computed content digest from
  pkcs7_get_digest() for data-signature algorithms, or make
  ima_check_blacklist() and the d-modsig field fall back to the
  IMA-collected file hash -- both would cover ML-DSA too.  I would
  like your input on where this belongs before implementing
  either.

Gu Bowen (3):
  crypto: ecc - add the SM2 P-256 curve and export vli_mod_add()
  crypto: sm2 - resurrect on top of the crypto_sig API
  KEYS: asymmetric: integrate SM2 into the certificate verification path

 crypto/Kconfig                            |  17 +
 crypto/Makefile                           |   6 +
 crypto/asymmetric_keys/pkcs7_parser.c     |   5 +
 crypto/asymmetric_keys/pkcs7_verify.c     |  10 +
 crypto/asymmetric_keys/public_key.c       |  27 +-
 crypto/asymmetric_keys/x509_cert_parser.c |  17 +
 crypto/ecc.c                              |  11 +-
 crypto/ecc_curve_defs.h                   |  35 ++
 crypto/sm2.c                              | 397 ++++++++++++++++++++++
 crypto/sm2signature.asn1                  |   4 +
 crypto/testmgr.c                          |   6 +
 crypto/testmgr.h                          |  79 +++++
 include/crypto/ecdh.h                     |   1 +
 include/crypto/internal/ecc.h             |  15 +
 14 files changed, 625 insertions(+), 5 deletions(-)
 create mode 100644 crypto/sm2.c
 create mode 100644 crypto/sm2signature.asn1

-- 
2.43.0

