Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466229;
	b=db+6JRlKWaG1JAL1Lrn4/blBVwJvq2nHMiyo3T9Z9PGJK0Ic+WqrqLmQDGOuuYwFUapT
	 amPKBOpw4+Fa/fYX/99+vUeY3U2iIoaO/VgeJO+quNAEV1u5989vdtuF6K+h5ijVZKhD5
	 n0piqlcStpxEkxc63aba2kPbGmDdmSmN4vaEbJvPbOwOL5Hk8ef/HuDHJkksk38bsZHmE
	 044CijALDQ2rrzdQWY7vjCELcHjEs1iKRZ/0c+MXMRDxGJvEZNaTlR9zbMA+zjrA2eide
	 KzQdfT70yyc1MA90tYNfinzJH+hxoqY7K5sOIdXdpbNnKKh/zZ4o+h5Ig9t4qgSlrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Yhh1NRgOpLch47PZyn32cFDKO0xsnuBB3lg1kSvEj/w=;
	b=3kHfPYOiBSxSjDjdjRaFrU3l0a4EHWZzPFFoWqBAAlhWNtO0v1nu0fUInBUm01zM7TnX
	 FsHwy0MYlPOuyPIdJXvEleQkz5jOi/3typOHVWr5/72/7nd1xLBT9/1GRYQRCmRFXxPr9
	 uqEyMPaplIZ7EQMeErBEPQCizaBmn7ebyVbr1ZgqMHXdANSuiF6N9ztJtvMUgCf6ChLQN
	 lZmaXOlomuV1FLF8IiOFyCgY4XNMYvrZtvQD3plWcHtLJUDx5I45paPK0A9wkxIQIgMpL
	 WlVbMAtMFiSco5y3CUNhe3WCspdgnXmy89rS2yvL4cSxxzujsxN/7Wbd95ESD6O4eEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgffwdmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E1CE760A6F4F;
	Thu, 17 Dec 2026 00:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgffwdmK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C76AA1F01565;
	Thu, 17 Dec 2026 00:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466228;
	bh=Yhh1NRgOpLch47PZyn32cFDKO0xsnuBB3lg1kSvEj/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RgffwdmKf/ZQVKLTwkBzZmOM/ZNkfjniekTppnp3UQ1KWNYsyqQ2T8GzUxYq0EkQe
	 jJs+JEhrrVQ2EUb5H+DvH3zTgxRXIoYhb2Q0Vfxu7ILlxy+J8oYlsLXS2FnDHpyd7n
	 TLsASwLfwCeClCUxAp7+CW7g5N3gQZTfeIp7EMWEs55e1Q1Ihiid1IKgrwKIZEFF8g
	 /GIQ7hC7xx5IX312E+mdRRcLQuBJhzAAANb8R1sHYCuVxCZtrt4JBkLXpCOgmTsi/j
	 MhEvLuKa585pJDYsYLbH2XfCktrorrwVmVJOdgEmVWED5ml8hz3LeWKwTWkY3J1AvX
	 yr3ox2Pg5H5Gw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jarkko Sakkinen <jarkko@kernel.org>,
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
Subject: [PATCH v4 36/37] docs: trusted-encrypted: Describe embedded TPMKey policies
Date: Thu, 17 Dec 2026 02:08:01 +0200
Message-ID: <20261217000802.3450604-37-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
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

Show the command encodings and replay order for embedded policies. Contrast
fixed PolicyOR branches with signed PolicyAuthorize entries and explain the
restrictions on external sessions and key updates.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 .../security/keys/trusted-encrypted.rst       | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index 2dc278c4c988..53c64fcc3dc0 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -595,6 +595,80 @@ RSA primaries (``rsaParent``) or import keys (``secret``).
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
+For ``PolicyAuthValue``, pass the object's authorization with ``blobauth=``.
+The kernel always uses HMAC authorization in this case.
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

