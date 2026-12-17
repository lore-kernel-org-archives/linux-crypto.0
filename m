Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551481;
	b=qCfZpNVT4DRpNQKM1kyRBrHmct37aTQ79yup93PGgIJjaB38ya/sNDzrGBF0liJ54e6a
	 N5Ft526dfZC1jxjem5LqCvRZp+jihGU/T+yisLJd9x5LlwzImZ8CTWSFtVDC6arQHc6mA
	 1Bv2OfmaThaw67jlxwqyVDgz/TI8ZIMoca+Eqs6G+KRZf9y1cH7ImrCe3eezkwDg8sJIq
	 Ikycdm/2vBQ9PRv/i9dXSD9napqFPxVBX5PMBCS9DnWuAG/9tf3fy58SPMiOg6xRKepI2
	 aQkx+UG1Ml31maR3ZToG6QlKBiPbGKyIv8Er5cnhYH5dScvQLEnl8xQneiVzadhHn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N7Os2IcHRDryJnPaQb67pAZOZQMr9vNnP1Np7m7WNS8=;
	b=xbngZc9VqvKesxdlk69PF6nYqR99PgXgKAto56ygJUA04va1nTfaAJTWfeH+CVsoaSOE
	 lWBaC/1SakNveUKj3xfQiX1TZNBBEZmbI/tpHnWcUl3/Hg9G0PGyQQSoNJTxf0jVtIWk2
	 JUlErSGJw/+QJzEVVhF9WgGSVRAxDJtpXHlhZ3fpJJ3N7UFpZgGYOPRZEruyj6K6QiJJX
	 coQnLJ4A7POd2EzBZXrppWqF8XPa5rTZSltnQQ4oWXTFIPch+E9E1eiABslgHJ8sbk8B0
	 EOP8KCav8mR56DIed0YizkEwwo9TGpHCefUUS1s+kVHPaJ8E1ldr7roCuYz2unoMzLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcVUaEoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 241DB606A323;
	Thu, 17 Dec 2026 23:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcVUaEoL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F27281F000E8;
	Thu, 17 Dec 2026 23:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551480;
	bh=N7Os2IcHRDryJnPaQb67pAZOZQMr9vNnP1Np7m7WNS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UcVUaEoLP054dkNXdJiuobGPrfcTiWaLulonsVsQulmOaHIdUiEUkI6nleLWFr451
	 rppkOqO1AQ0lpyofkf3YyV0wVlFPxTZKEW55OkEa5051n49UyIq0TwxLoJsM77LdGt
	 jnAq5bd5uk3g2c/hLxfMMjtW3hF356E58Il2LluPDdFtOY0eY6wbdh0Fkk5Wl0lUqe
	 a/P4amfkkqF07P+0zXsRj5WeUtr69Vr1KX//2QYP6CPgVfOnszO8TKUMU9RFF9TIm1
	 OpBYt249un5UEobhnbnyZ+wklfn3o0c2Jq8jw317yuiuRqJgCWsJQNmHiaUGB7Coul
	 HFzbl6QevvrUw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	stable@vger.kernel.org
Subject: [PATCH v5 01/38] KEYS: trusted: Validate public_len before reading key attributes
Date: Fri, 18 Dec 2026 01:50:29 +0200
Message-ID: <20261217235106.2732079-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The objectAttributes field occupies bytes 4 through 7 of TPMT_PUBLIC.
Reject shorter public areas before tpm2_load_cmd() reads the field.

Cc: stable@vger.kernel.org
Fixes: e5fb5d2c5a03 ("security: keys: trusted: Make sealed key properly interoperable")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/trusted_tpm2.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..621f8ffba17e 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -425,6 +425,9 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (private_len + 2 + public_len + 2 > blob_len)
 		return -E2BIG;
 
+	if (public_len < 8)
+		return -EINVAL;
+
 	pub = blob + 2 + private_len + 2;
 	/* key attributes are always at offset 4 */
 	attrs = get_unaligned_be32(pub + 4);
-- 
2.47.3

