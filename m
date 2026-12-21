Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835982;
	b=SANM/FFGJMOhdiOcoONJdePkMrV9s1i3jHXy7ySMa9r1T7fRjCih3hgdTC7e+bmCwR/Z
	 CSljGHT0+dB6hLQcxf/KmyAopW0yHFN2Sv+9aj9B/l+0MPUEHNcYswPvPVR/awPgMWNlW
	 s5FnsbD5R0ryBdyymQAEktaEkEknTEtUlw0PipkAYDxaKPDdNdtmwX9NNtbduYhkBlT2q
	 Ee9OMlh82jHjsZJBf+p4WEzhyhzLCEcpy+O8pvAahRQE/SFXsKRYmFqG/BdUWkpCQozbn
	 Eoh1HaRaIYyR13C8QL3TbFwuUNz5uY6ir7WVTwUnsGY4Da07EnqKvVOUSjaKZASMc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KWLKgueENUdeXU6/AYMHEfogXmuK2O8Ik9mpRhTo3es=;
	b=Mh9iv0FjUeC7X08ZnK6OCsSwdrYxunylLyQq/80fzHgge+Jnww2g1Wm0suUOaeqzYbTh
	 rdLBdov4Ng3zJgkyxaHFmpX8QOYItra4PUsHlabqd6vGmvUzzciTyg3s4ryUOSbxJZx/Q
	 fGQCdpxkU9dJu0Cwkyi5SC9yLoNO5S83+FFNNl95T9suELI6D2nZBw2GGfjdfaiiijTh0
	 fInk7hijohr76tTs0Af8+MeMoIxZ87cXSh7cTA7uG5JH3OrFLa3eOSsQ+Jp3o3dta2saX
	 B2Xd6IHUXS4gdVG9R1ZImQmDbZTWe04XDek/2qLGHzISpODdkH3OdrbkyiZ9FnTSbdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVG1oyQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BE5A1606A31A;
	Mon, 21 Dec 2026 06:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVG1oyQc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B769F1F000DA;
	Mon, 21 Dec 2026 06:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835982;
	bh=KWLKgueENUdeXU6/AYMHEfogXmuK2O8Ik9mpRhTo3es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVG1oyQcytlnbZkq87PMydHfROfNDGTKYw1iijVxm6FzeNLxgv2ATrBC3blG2udrv
	 hUYMtU0hahEfDhD9g7ko2VbnRA2q84fgmjSM2pXLiiN8qRIUuEsfoQmRuVuR5jSP7U
	 mXbtBEM6YuQa/XRuCluk8mcreXsbhAMAlNacgmctkKzbwnszG//VvxC9xEiZWWNlcM
	 ZEs7soG9vxSoWrGZ7El5FczBhTa3kxa3qAjzC1ggkAO4x7XhAOiAwLLHo/dNmbcoVa
	 nZmKOG9gSwPoour174KeiysxM+6vTBlzMXZIb59b2mcEMEeamD23rmuqK00Ucwavd4
	 LpR5/fIExvExQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v3 15/15] MAINTAINERS: Add an entry for the TCG headers
Date: Mon, 21 Dec 2026 08:51:49 +0200
Message-ID: <20261221065150.3010904-16-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221065150.3010904-1-jarkko@kernel.org>
References: <20261221065150.3010904-1-jarkko@kernel.org>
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

The TCG algorithm identifiers and hash helpers are shared by the TPM
driver and trusted keys. List Jarkko Sakkinen, Jason Gunthorpe and James
Bottomley as maintainers and keep the headers in the linux-tpmdd tree.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index af83382edde8..8bcefd6b885f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27981,6 +27981,16 @@ L:	linux-media@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/media/dvb-frontends/tc90522*
 
+TCG ALGORITHM IDENTIFIERS AND HASH HELPERS
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+M:	Jason Gunthorpe <jgg@ziepe.ca>
+M:	James Bottomley <James.Bottomley@HansenPartnership.com>
+L:	linux-integrity@vger.kernel.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
+F:	include/linux/tcg.h
+F:	include/linux/tcg_hash.h
+
 TCP LOW PRIORITY MODULE
 M:	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>
 M:	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>
@@ -29087,8 +29097,6 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
-F:	include/linux/tcg.h
-F:	include/linux/tcg_hash.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
-- 
2.47.3

