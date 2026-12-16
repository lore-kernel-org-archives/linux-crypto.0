Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455009;
	b=lt6JMyfSk+kj38sf7+H6mN/qogJGQSzAl2EGWvAudXpoaClJfaCaoby3dooqNiNS31EJ
	 IEdDTK1osbcoiPWn6rIRMf1fCtcdyB3XpoOfgV/ZeAYwdVpiY0JOQAxdHC+I4J58pJ82l
	 vT+vXGNl5dhLPNVW0zuSbES82anDGQJCgFCGPTTFjrBEd+6w6W0FfrLVjiUk5LmB9embu
	 X0DEtWkySxRsur2Y6XqPT+wXY2XyslY+CBeeoT88ZgHvYRXJx9MpTr9W+fA7j3lTrz/jq
	 VyT0c1lJRWxAzHnfgmjAkCQSsDCbeDS9IFGzigTzokcAXpRjoTv/K/y+HvpE8pcJ5dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nmqu4/avtLAOKqckDHvtMzIXyutNjPX+lCqevB12Xyc=;
	b=ksYrZwUxP8D4QTtF8wL6ijU4EeuvOJ17umsBKg/BGkjWQLWry+wPqX1s9SAgJ6tM7L8w
	 B8ym2D50QecYvGECF57RxwF1Zb/hYZouCxLZKTbNDD+okHlxytMmIj4yNxqYvYaD36PIX
	 cVKD4Oicyi3gKBwe8/Bni3g1+Kdx2fNgNHYUfE49IbsBPaMdL0AoGZBkKBCVQrYav13uW
	 3n5qy9iiY7JGEZTzaM7zeZVZJc2FOlbGd5WmD5vMg/UcC8IjxRBB3Jz5kb0ubMkW9P7Sa
	 jCD4En9SuMd7oRuGK+5fHbR2sZBiaSnQc38RGtlv3lIcnR2a/maRN4qI6S6fZ94rqRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCK1FJYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0EA1C606BD5D;
	Wed, 16 Dec 2026 21:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCK1FJYk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 537581F00936;
	Wed, 16 Dec 2026 21:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455008;
	bh=nmqu4/avtLAOKqckDHvtMzIXyutNjPX+lCqevB12Xyc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iCK1FJYkgzOzPMlVkS5kHBwsNXVnO+EIwRwoibW+B8/ytM6O4kvYwW1t8t16maD3e
	 cv2ymQehvwsrq+YSbJzOXOkNd93t6pbtrMAJN4bZUQNUQsyQATHRq6EF2Nrfr9k8lm
	 xthOx8+SF/3nwPt0NP9v1OF0km8Ok1PcwT9T/2uMqs1gr5gdbdBVTmiSJyBC4jNJWQ
	 x7O3akQmKSIDpWvfmo2ml1tPo6CekCH2d+dKzxjv2wcwdiyZK77X5mWS8pPwjgngtj
	 qh+i3MKJ+obIvTVfcHBa5yzMmH4v32brK5ACB/fkZfDDKhGfyV4CI9QEyQDQEApc+A
	 OONlvvKNb7aHw==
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
Subject: [PATCH v3 34/37] docs: trusted-encrypted: Correct the TPMKey field descriptions
Date: Wed, 16 Dec 2026 23:01:08 +0200
Message-ID: <20261216210111.2704474-35-jarkko@kernel.org>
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

The TPMKey field descriptions swap the public and private areas and omit
their size fields. Describe the complete TPM2B values, the plaintext limits
for new and loaded keys and how emptyAuth and blobauth= work.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../security/keys/trusted-encrypted.rst       | 69 +++++++------------
 1 file changed, 23 insertions(+), 46 deletions(-)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index ddff7c7c2582..26b78e6c4679 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -266,18 +266,21 @@ Or with the Intel TSS 2 stack::
 Usage::
 
     keyctl add trusted name "new keylen [options]" ring
-    keyctl add trusted name "load hex_blob [pcrlock=pcrnum]" ring
+    keyctl add trusted name "load hex_blob [options]" ring
     keyctl update key "update [options]"
     keyctl print keyid
 
     options:
        keyhandle=    ascii hex value of sealing key
                        TPM 1.2: default 0x40000000 (SRK)
-                       TPM 2.0: no default; must be passed every time
-       keyauth=	     ascii hex auth for sealing key default 0x00...i
-                     (40 ascii zeros)
-       blobauth=     ascii hex auth for sealed data default 0x00...
-                     (40 ascii zeros)
+                       TPM 2.0: required for new, update and legacy blobs;
+                                TPMKey blobs carry their own parent handle
+       keyauth=      sealing key authorization (40 hex digits, default all zeros)
+       blobauth=     sealed data authorization (TPM 1.2: 20 zero bytes by
+                     default; TPM 2.0: empty by default)
+                     A 40-byte value must be hexadecimal on both versions.
+                     TPM 2.0 also accepts a password without whitespace up
+                     to the object's name digest size (at most 64 bytes).
        pcrinfo=	     ascii hex of PCR_INFO or PCR_INFO_LONG (no default)
        pcrlock=	     pcr number to be extended to "lock" blob
        migratable=   0|1 indicating permission to reseal to new PCR values,
@@ -292,10 +295,9 @@ Usage::
                      same policy and with the same hash algorithm as was used to
                      seal the key.
 
-"keyctl print" returns an ascii hex copy of the sealed key, which is in standard
-TPM_STORED_DATA format.  The key length for new keys are always in bytes.
-Trusted Keys can be 32 - 128 bytes (256 - 1024 bits), the upper limit is to fit
-within the 2048 bit SRK (RSA) keylength, with all necessary structure/padding.
+``keyctl print`` returns the sealed blob in hexadecimal. Specify the new
+key length in bytes (32 to 128). A TPM 2.0 key loaded from a TPMKey blob
+can contain as little as one byte.
 
 Trusted Keys usage: TEE
 -----------------------
@@ -397,9 +399,8 @@ Examples of trusted and encrypted key usage
 
 Create and save a trusted key named "kmk" of length 32 bytes.
 
-Note: When using a TPM 2.0 with a persistent key with handle 0x81000001,
-append 'keyhandle=0x81000001' to statements between quotes, such as
-"new 32 keyhandle=0x81000001".
+For a persistent TPM 2.0 parent, use ``new 32 keyhandle=0x81000001``.
+The resulting TPMKey blob includes the parent handle for ``load``.
 
 ::
 
@@ -553,10 +554,7 @@ but may expand to other usages that require 32 bytes payload.
 TPM 2.0 ASN.1 Key Format
 ------------------------
 
-The TPM 2.0 ASN.1 key format is designed to be easily recognisable,
-even in binary form (fixing a problem we had with the TPM 1.2 ASN.1
-format) and to be extensible for additions like importable keys and
-policy::
+The TPM 2.0 trusted key backend stores sealed data in a TPMKey structure::
 
     TPMKey ::= SEQUENCE {
         type		OBJECT IDENTIFIER
@@ -566,30 +564,14 @@ policy::
         privkey		OCTET STRING
     }
 
-type is what distinguishes the key even in binary form since the OID
-is provided by the TCG to be unique and thus forms a recognizable
-binary pattern at offset 3 in the key.  The OIDs currently made
-available are::
-
-    2.23.133.10.1.3 TPM Loadable key.  This is an asymmetric key (Usually
-                    RSA2048 or Elliptic Curve) which can be imported by a
-                    TPM2_Load() operation.
-
-    2.23.133.10.1.4 TPM Importable Key.  This is an asymmetric key (Usually
-                    RSA2048 or Elliptic Curve) which can be imported by a
-                    TPM2_Import() operation.
+The ``type`` OID identifies the object::
 
-    2.23.133.10.1.5 TPM Sealed Data.  This is a set of data (up to 128
-                    bytes) which is sealed by the TPM.  It usually
-                    represents a symmetric key and must be unsealed before
-                    use.
+    2.23.133.10.1.3    Loadable asymmetric key (TPM2_Load)
+    2.23.133.10.1.4    Importable asymmetric key (TPM2_Import)
+    2.23.133.10.1.5    Sealed data (1 to 128 bytes)
 
-The trusted key code only uses the TPM Sealed Data OID.
-
-emptyAuth is true if the key has well known authorization "".  If it
-is false or not present, the key requires an explicit authorization
-phrase.  This is used by most user space consumers to decide whether
-to prompt for a password.
+Trusted keys accept only sealed data. ``emptyAuth`` tells userspace whether
+it should prompt for a password. The kernel ignores this hint.
 
 parent represents the parent key handle, either in the 0x81 MSO space,
 like 0x81000001 for the RSA primary storage key.  Userspace programmes
@@ -599,13 +581,8 @@ TCG defined template will be generated on the fly into a volatile
 object and used as the parent.  The current kernel code only supports
 the 0x81 MSO form.
 
-pubkey is the binary representation of TPM2B_PRIVATE excluding the
-initial TPM2B header, which can be reconstructed from the ASN.1 octet
-string length.
-
-privkey is the binary representation of TPM2B_PUBLIC excluding the
-initial TPM2B header which can be reconstructed from the ASN.1 octed
-string length.
+``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
+and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
 
 DCP Blob Format
 ---------------
-- 
2.47.3

