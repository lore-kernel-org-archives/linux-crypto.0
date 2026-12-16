Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455016;
	b=0ORsefsO+MZ1rxVM/x8tTWBUcVj597W92DN05kUpH9Ln9/39eVU0JHhEw16zMMc1bFqL
	 Pk70IcdV/+OQmXx8w2Jah7tl3FGTK4huGahneBsLsnujP4dBV95aZPkgPjUu+Au1jQdFo
	 LO92+pvHa8eFMmLYRNhBGABQd5noVKicm14gRTpf4VEd2s3fHsW46H9PZA03EbgwnPDR3
	 dXgikBZHi9g5fpZEs/wkUc5lCSv8URgjnz9dLESpFWxzun5srIOoFlHX3OhJeyjKDUW7x
	 vg2pZqTdhYutEO2DqpP8GYzin5msLYCwVho2yhRFEGgHlqJ1myc6hV2q2Xf7PB8pBMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i9wHibJbp/42P7PFVUpu3GdURxiw2VTXlj1JUCBCmdA=;
	b=Bv3C6sAfjbf82+Y2yAuYPwBCySs1F9eP1Rshxj6+V/L5ivaUKe2e5RRvxlhfgCvjLC1U
	 WWZSxrPV90YWpMFqUzeBCPdj8h9tdbhRl9ef6UmcY7ulS3U1ftvPg7qC8NxAX/t/mr4TN
	 acihNZ5bco12Ly5yAI8ryfV/t1E/mf8vnBikfPM2YdndyZDSlaSvyCAO5erJsbS274Cxt
	 NVYY/nIlWR1/LoQw/7qu664Ss7P3pRU3DxX3Rep9n9kOVPNlisW8ZBK60JjH/nncYiIT/
	 gziEAQlfSUwRTFVWKGC/FbD3xks+Ar1u2/cam/wxuwm9A3moZjTI8Zn27Ei0ePMHUqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFrb3xDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DCD97606A32E;
	Wed, 16 Dec 2026 21:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFrb3xDi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 907D01F00936;
	Wed, 16 Dec 2026 21:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455016;
	bh=i9wHibJbp/42P7PFVUpu3GdURxiw2VTXlj1JUCBCmdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gFrb3xDiy8rYKuh//GAQDm9vfTJSFyM9GaJB8unlqx+VfkoYhkBefovieCO/mLb7G
	 5LXFAF1LCwNOdgKqyPN1ol2FK6uKrrY+Ao2Uh4VNAeaTc1zTRA/607cD9+d0ScabHg
	 6secLDb+vTsS04vt61jBWPSzkx2wSeTNCw8JGQX53txR6XsP7VheWfFa47CH+QEa8j
	 Ls4dGnJ9yrw2c9CTTe6J6AaaYcgsH1ICqWIfL/2cf9YxDCqJUaIz6+KbaYaqNBUocg
	 JtOhFLpFEX4mlOtNDVO2J3VxxmnVGoGlUYKcr+qUNpzYqDQG0zNV18PvaA3SOFMimc
	 pBqZL9XfnEp9g==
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
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v3 36/37] docs: trusted-encrypted: Describe embedded TPMKey policies
Date: Wed, 16 Dec 2026 23:01:10 +0200
Message-ID: <20261216210111.2704474-37-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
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

Show the command encodings and replay order for embedded policies. Contrast
fixed PolicyOR branches with signed PolicyAuthorize entries and explain the
restrictions on external sessions and key updates.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../security/keys/trusted-encrypted.rst       | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index 2dc278c4c988..fdf6c89b6c49 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -595,6 +595,81 @@ RSA primaries (``rsaParent``) or import keys (``secret``).
 ``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
 and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
 
+Embedded policies
+~~~~~~~~~~~~~~~~~
+
+A TPMKey with a ``policy`` needs no userspace session. The kernel checks
+the policy digest against the public area before contacting the TPM. It
+uses the object's name algorithm (SHA-1, SHA-256, SHA-384 or SHA-512),
+independently of the PCR banks.
+
+The blob may contain up to 2048 bytes and 24 commands across ``policy``
+and all ``authPolicy`` entries. Do not pass ``policyhandle=`` or use
+``keyctl update`` with an embedded policy.
+
+Each command in ``policy`` has this form::
+
+    TPMPolicy ::= SEQUENCE {
+        commandCode	[0] EXPLICIT INTEGER
+        commandPolicy	[1] EXPLICIT OCTET STRING
+    }
+
+``commandPolicy`` omits the TPM header and session handle. The following
+examples use ``||`` for concatenation::
+
+    PolicyPCR           PCR selection || digest without size
+    PolicyAuthValue     no parameters
+    PolicyCommandCode   command code (4 bytes)
+    PolicyLocality      locality (1 byte)
+    PolicyCounterTimer  operand without size || offset (2 bytes) || op (2 bytes)
+    PolicyOR            TPML_DIGEST (2 to 8 digests)
+    PolicyAuthorize     TPM2B_PUBLIC || TPM2B_DIGEST || TPMT_SIGNATURE
+
+``PolicyPCR`` also accepts TPM wire order: a sized digest followed by the
+PCR selection. For ``PolicyAuthValue``, pass the object's authorization
+with ``blobauth=``. The kernel always uses HMAC authorization in this case.
+Bus protection also encrypts the unseal response. ``PolicyPassword`` requires
+an external session supplied with ``policyhandle=``.
+
+Alternative boot states
+~~~~~~~~~~~~~~~~~~~~~~~
+
+To allow alternative paths, start ``policy`` with ``PolicyOR`` or
+``PolicyAuthorize``. Put the common commands after this first command
+and the alternatives in ``authPolicy`` as a sequence of entries::
+
+    TPMAuthPolicy ::= SEQUENCE {
+        name    [0] EXPLICIT UTF8String OPTIONAL
+        policy  [1] EXPLICIT SEQUENCE OF TPMPolicy
+    }
+
+Use ``PolicyOR`` for states known at sealing time. For example, allow
+either of two PCR assertions, then require the same authorization value::
+
+    policy:        PolicyOR (digest 0, digest 1), PolicyAuthValue
+    authPolicy[0]: PolicyPCR (SHA-256 PCR 7)
+    authPolicy[1]: PolicyPCR (SHA-256 PCR 5)
+
+Each digest must match one nonempty entry in list order. Entries may use
+``PolicyPCR`` and ``PolicyCounterTimer``. After a match the kernel sends
+``PolicyOR`` and runs the common suffix (here, ``PolicyAuthValue``).
+
+Use ``PolicyAuthorize`` to approve a new image without resealing the key::
+
+    policy:        PolicyAuthorize (key, ref, TPM_ALG_NULL)
+    authPolicy[0]: PolicyPCR (image A), PolicyAuthorize (key, ref, sigA)
+    authPolicy[1]: PolicyPCR (image B), PolicyAuthorize (key, ref, sigB)
+
+Each entry must end with the same signing key and ``policyRef`` as the
+main policy. Before that, it may use ``PolicyPCR``, ``PolicyCounterTimer``
+and ``PolicyCommandCode``. Sign ``policyDigest || policyRef`` without the
+size fields, using RSASSA, RSA-PSS or ECDSA and the signing key's name
+algorithm. Removing an entry does not revoke a signed policy.
+
+For both forms, the kernel tries entries in file order. It restarts the
+session on a PCR, counter/timer or signature mismatch and runs the common
+suffix only after the TPM authorizes an entry.
+
 DCP Blob Format
 ---------------
 
-- 
2.47.3

