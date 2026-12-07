Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674235;
	b=rt2ID/gHGGJQS5Xg6iquwFDw7aCVGgN4qyJd0Bmwf8P/FL1jS9rvgrm5L+Lj5n7v0wau
	 /7+lABRtJMlMZbeKrYdJ1adV1Vhy/jzuf/FlCc6OIPbX3IQfsbsC5Ext53Oa9n1TdLEz3
	 6964wswohxzDwL0EHk0j47MfmF2QS0eHUqogBirTo3HaMnrvISL7wJvz7aa+o4cXWD8gX
	 SR0O1MWWqmK8Z6ZLxfTrfOPfJbeQ1zDQ8CotYkVaOR3hRFlN0AKh73bP/ztHOrAXDQwvK
	 0lkyKUBdI0qmMY9MICSbxhQRFJPWCh7O//EljCWDEzObHIoNwXUuw0vm11YUNmX+HLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674235;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=muBSFaHix77XOtLW68VJbpUQLPhkmlecQkRo48pAcHY=;
	b=EcF+nRx8WXRFsqLPIlRi13tRhK7Zje1qABpP+M7XgSKZO1eOPFDVLdmh2ZJBbJWAsd1Y
	 oa5W2rt+y+F+wYdPr63JYkAjjSN43G82qBmgiSdfCDQtSbxSACpcnPDTq9aIXoe8qlYvA
	 ENIneeJyU4i/Z6yISJc+RYsAD2qu9pVFPrpXI650xfECSU80reYN7q4NNxmnHdcOUZmNf
	 9ITsgMbqMDY3A7evo4AwvBCUJpjz3fuMiHBto/CuJIgIRcGADlGTrrrkSwy6FEwD7E4Ht
	 zvNm3l67vyCM0gl9btlLhYKX0jDlOORdq6+VHUvn4OtjWNBxpj6RJkCPCbZOkZu4oIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=hnlCL+mm;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A23606A31D;
	Mon,  7 Dec 2026 20:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=hnlCL+mm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796674233; x=1796933433;
	bh=muBSFaHix77XOtLW68VJbpUQLPhkmlecQkRo48pAcHY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=hnlCL+mmQiUeOQ8Rku355OW9OulGGYjdLOOJF6suxhMOb2oqi4oRMbMfWgVgaK6TH
	 wltBfNzK6cLpooyhyojkeQWEtkNP+YW8rbfBKpTkvcRrcQylvvrYRq3VdRE0lzPmGt
	 QEkRYEQ8P0Eg/KZIcpjgL6qAvEJ06Q3U7a0Cqd1wSg6+rCAeJE16dfGJRRmaH910SU
	 pXgkCOqGarGntqN8LaO9bdPLXqyrO2HgWlemJ/BJ6S9FHtIYPb+6L7J83eJd8NzMV3
	 zf7DBHWUYaAnKAFQrxq1Wzw4jGBnNtNvt20AZADr0ncQPsVP6SVq47wQUvR7zK96HJ
	 1o9tUZHZHIqew==
Date: Mon, 07 Dec 2026 20:10:27 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v3] crypto: jitter - fix permanent health failure flag using &= instead of |=
Message-ID: <20261207201010.995794-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 47acace7d86721234277c9258e91a5949de5b1d4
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

jent_read_entropy() is supposed to permanently retire a jitter RNG
instance once its startup retest confirms a health-test failure
wasn't transient. The line meant to record that uses &=3D instead of
|=3D. &=3D can only clear bits already present in health_failure; it
can't set the permanent bit on its own, which is backward from what
"mark the permanent error" needs.

In the common case this line runs with only an intermittent bit set,
so the &=3D clears health_failure to 0 instead of setting the
permanent bit.

jent_health_failure() only reports a failure when fips_enabled.
There, crypto_jent_get_bytes() panics on this same call's -3 return
before any later call could observe the incorrectly-cleared state,
so the bug has no observable effect today. It would matter again if
the panic-on-failure behavior ever changed, or if this code were
reused by a caller that doesn't panic on -3.

Fixed by using |=3D to set the permanent-failure bits instead of
clearing everything else.

Fixes: cf27d9475f37 ("crypto: jitter - use permanent health test storage")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v3:
 - Updated to correct function name crypto_jent_get_bytes().
   (Sashiko's automated review.)

v2:
 - Corrected the description of this bug's impact.
   jent_health_failure() only reports a failure in FIPS mode, and
   the caller panics on that same -3 return before any later call
   could see the incorrectly-cleared state, so this doesn't let
   entropy generation resume from a failed source the way v1 said.
(v2-v3 found by Sashiko's automated review.)

Verified with a standalone check mirroring the exact bit values
(JENT_RCT_FAILURE =3D 1, JENT_RCT_FAILURE_PERMANENT =3D 1 << 16, etc.):
the unpatched line reduces health_failure to 0 starting from an
intermittent failure; the patched line correctly preserves and sets
the permanent bits.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 crypto/jitterentropy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/jitterentropy.c b/crypto/jitterentropy.c
index b024bff7024a..3f2fe61c25f4 100644
--- a/crypto/jitterentropy.c
+++ b/crypto/jitterentropy.c
@@ -628,7 +628,7 @@ int jent_read_entropy(struct rand_data *ec, unsigned ch=
ar *data,
 =09=09=09 */
 =09=09=09if (jent_entropy_init(0, 0, NULL, ec)) {
 =09=09=09=09/* Mark the permanent error */
-=09=09=09=09ec->health_failure &=3D
+=09=09=09=09ec->health_failure |=3D
 =09=09=09=09=09JENT_RCT_FAILURE_PERMANENT |
 =09=09=09=09=09JENT_APT_FAILURE_PERMANENT;
 =09=09=09=09return -3;
--=20
2.51.2

