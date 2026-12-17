Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551610;
	b=WxBfUniPk91Hij1O0Nm9w6a66Y23kl0ePSCYIicyNOCOLH0KZaVMG18MGIULzlNw+mB6
	 90yWVeRcblEIrj0GCcHyv33g0hdcqOxLpQ/bH1sL8fc/34VFQgaouCEK1xQMRVX3NNs9b
	 oXvekR23qPGznhrrm5Hs6sfQaDPzxEq5QhUw6ZOSRBufTOPM9sUPZmlOsUsfUX4QEsKaF
	 9JkhTElu9XsfgtQLg9c2AVadkxCzgx7kuV27v0WatUR8Kt7pN9AsX2h0TdG2AYTtyEaTD
	 1zOxCaX3+eiiv+sxV8Wzxkg9dX9N0L1EI6L4RLGYIt6y5RE8vtkP6Xv7qGK+lloP6Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FtHvOAdeGfkfz7Snia2QYuavmZXIGDSBhsp9GwF+AYE=;
	b=i4QClI5hyy68uMsFdetPvE154T4mRvSrMCgjFqcy4INbkWRSWJLXMd0x5m67fXAYfROf
	 9n6qDFz6VwtPbiwYMEjv2ErsU0vnuRzm6xHI4j7QIN14/jft4RNJ3XwVkcXtJOe6E+LhG
	 dyDeZITEr88SvG+dB+vzdnFMJI4O/JFE+u8MLwrw4M2WNOrVJoXnZCqowSyN+zdTzoEJk
	 i26cgLgxZspHSU1HORcUtb8IaD54RRcGJr2lnZE8n4HHciyKN3BrNZD25ojBG50v0E0Jn
	 tCSOg+XhQXVjfgGTcFS8xQMlpelDvvDcIVmbOVdLNispzWB311UT0haia/BZVaGi35A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6F434MU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 78EDB606A687;
	Thu, 17 Dec 2026 23:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6F434MU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id ABE2E1F000E8;
	Thu, 17 Dec 2026 23:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551610;
	bh=FtHvOAdeGfkfz7Snia2QYuavmZXIGDSBhsp9GwF+AYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d6F434MUjKC8A8EKD+s/Xly/eCSRlKrkUpdwGO6j+WBxv2uZq2G3WAOWGqWc/bmXH
	 JNAADtPRxAJITJd9UPSU1WaWEbQPtGz+OY/SShgNCOmJDOI+Scuxudd9BuaVUzEPOk
	 jLjwCd3igGIDgObsz0xMMdn22C/weV9eDNlgKcPppl6m6YkH82OZ31dn/yg0cbR0Ya
	 zy9j2q8V34cRLpG8WHUBpc21HQuzP9p6d4a/y0wb/Ge9uCliYGxBnRe2SamLHA+0Mv
	 HbUpkQqCeCiKFw+sXmLo++iY2Qr13fR2Gytyd+jmc8r4rKTxN5V/IFldZAd4xWBWL+
	 rEXL2WIKh8edg==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 35/38] docs: trusted-encrypted: Correct the TPMKey field descriptions
Date: Fri, 18 Dec 2026 01:51:03 +0200
Message-ID: <20261217235106.2732079-36-jarkko@kernel.org>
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

The TPMKey field descriptions swap the public and private areas and omit
their size fields. Describe the complete TPM2B values, the plaintext limits
for new and loaded keys and how emptyAuth and blobauth= work.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 .../security/keys/trusted-encrypted.rst       | 74 +++++++------------
 1 file changed, 27 insertions(+), 47 deletions(-)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index ddff7c7c2582..f238eaf1af14 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -266,18 +266,22 @@ Or with the Intel TSS 2 stack::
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
+                     Both versions decode exactly 40 hex digits as 20 bytes
+                     and reject any other 40-byte string. Only TPM 2.0 accepts
+                     other lengths, as literal passwords without whitespace,
+                     up to the object's name digest size (at most 64 bytes).
        pcrinfo=	     ascii hex of PCR_INFO or PCR_INFO_LONG (no default)
        pcrlock=	     pcr number to be extended to "lock" blob
        migratable=   0|1 indicating permission to reseal to new PCR values,
@@ -292,10 +296,9 @@ Usage::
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
@@ -397,11 +400,10 @@ Examples of trusted and encrypted key usage
 
 Create and save a trusted key named "kmk" of length 32 bytes.
 
-Note: When using a TPM 2.0 with a persistent key with handle 0x81000001,
-append 'keyhandle=0x81000001' to statements between quotes, such as
-"new 32 keyhandle=0x81000001".
+For a persistent TPM 2.0 parent, use ``new 32 keyhandle=0x81000001``.
+The resulting TPMKey blob includes the parent handle for ``load``.
 
-::
+With the default TPM 1.2 SRK::
 
     $ keyctl add trusted kmk "new 32" @u
     440502848
@@ -553,10 +555,7 @@ but may expand to other usages that require 32 bytes payload.
 TPM 2.0 ASN.1 Key Format
 ------------------------
 
-The TPM 2.0 ASN.1 key format is designed to be easily recognisable,
-even in binary form (fixing a problem we had with the TPM 1.2 ASN.1
-format) and to be extensible for additions like importable keys and
-policy::
+The TPM 2.0 trusted key backend stores sealed data in a TPMKey structure::
 
     TPMKey ::= SEQUENCE {
         type		OBJECT IDENTIFIER
@@ -566,30 +565,16 @@ policy::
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
+The ``type`` OID identifies the object::
 
-    2.23.133.10.1.4 TPM Importable Key.  This is an asymmetric key (Usually
-                    RSA2048 or Elliptic Curve) which can be imported by a
-                    TPM2_Import() operation.
+    2.23.133.10.1.3    Loadable asymmetric key (TPM2_Load)
+    2.23.133.10.1.4    Importable asymmetric key (TPM2_Import)
+    2.23.133.10.1.5    Sealed data (1 to 128 bytes)
 
-    2.23.133.10.1.5 TPM Sealed Data.  This is a set of data (up to 128
-                    bytes) which is sealed by the TPM.  It usually
-                    represents a symmetric key and must be unsealed before
-                    use.
-
-The trusted key code only uses the TPM Sealed Data OID.
-
-emptyAuth is true if the key has well known authorization "".  If it
-is false or not present, the key requires an explicit authorization
-phrase.  This is used by most user space consumers to decide whether
-to prompt for a password.
+Trusted keys accept only sealed data. When sealing, the kernel sets
+``emptyAuth`` to true if the object's authorization value is empty and
+omits the field otherwise. Userspace can use this hint to decide whether
+to prompt for a password. The kernel ignores it when loading the key.
 
 parent represents the parent key handle, either in the 0x81 MSO space,
 like 0x81000001 for the RSA primary storage key.  Userspace programmes
@@ -599,13 +584,8 @@ TCG defined template will be generated on the fly into a volatile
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

