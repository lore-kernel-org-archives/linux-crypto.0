Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872399;
	b=SwUyIYAsS8Q/WJSZwUa4piTl/YHl9PDcJH5jmEYXxtHYwFjeIQ/hCksmu19sQ0ceq5wh
	 u4WrxxzSaJ9u73adKmrdBidDAN0G0JcOFvhKg6z7K2y6jPTik6Ge2WD0qhUe3LvW9tWrl
	 lDQyl+XdjcR8z0dlvC57wqyJFiKMf0Cwu0Hott61ao/HwrA3yXWx4aGsPeVSQObKcboAW
	 7NB14RczVvpqYzGbvwAf4nC4Xct7eOhff6a/L+W9BKc3lEbRrmA0huLj0/Q0MKQ/aNQ/c
	 nVf+YhO394LcCUgvrf8MkShEjeQQeF1UF/wqnUHU5QleHmpMTbabKi3kSJK5oxmxziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872399;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=XrPrKq+9wqn+5glrkNDaOQZk4B0KEdLixwLn5vq+KiQ=;
	b=lvOQ0ShBOPXJNWInbD+O5JQ0wse+QUBvkbnBK3Lk1fjZfUQc7FjqWD/PDXQbIY5lShW/
	 Ky+fBb1SqNK2WPobTa1eR7+SBl/m4YRaQ71t/Vt+hhrLEYUA0apiIpDzdROgVQ+ly/ZxD
	 3GoMDOvcPwVN+urBGrLAOYAHZEkY4l65iX8pIBEvPsYyFxEcQoMosVtOpa58aMZdm/hiv
	 0GR+we1uCQ1ImY9cJCYjNTyhYf0PIR+8syY6A9v+2Pwsjc/vd6YL3PsAgGvNLRw5VVhvp
	 JwoH53BZwB4YXDT6qN4XMLErv7oTAwQ1G0kB8vZJ06BzF9nF60vsMM8gKxGZUs3O16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02089606A31F
	for <linux-crypto@vger.kernel.org>; Sat,  2 Jan 2027 06:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02089606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-580350eb90aso1824474b6e.1
        for <linux-crypto@vger.kernel.org>; Fri, 01 Jan 2027 22:46:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872398; x=1799477198;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XrPrKq+9wqn+5glrkNDaOQZk4B0KEdLixwLn5vq+KiQ=;
        b=xodslNjXYHoqERdtUfv5ZL3tbtcf6JamEpWYGyTa6Tc/iB6xvKZ0OWubCjgaway0IQ
         +c1mZyvDh8RqdVHdxPI5Cm5/7Iz2PN9g+ZQMJZu9ltSRJcwrp95g2/F7Fmv1sk8yhJlo
         dSAuc7UeIja0Sz5OUX5c0KK3uEoSJ6BYCMsMTM4GydMfogBvnMGpFRYh5a2PYl1D2Gaw
         dkZ93j6mhzOU9Wxo4eWODw4vBaBiLzui4a5oWHiWfUWyHpnQWJ69Q2f3BmLOEyM6s33j
         CKcVRAiXMQq6jniVGD8Ls/xmaqqHgsqE574IXe88mNJgZOxtaw0WXPDUlhY3Y32V4QAe
         uJhA==
X-Forwarded-Encrypted: i=1; AL+hErGPddX+gfEeHl/LybkwH7ZQEDl06IfhbeC4PROVxzRu9INsCR9bF/hwSPjhK9B08+Q0GyC6lPePMsD2JVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8tcUiUxe6KhDb3Mqy6c93n2hVkcyCfqaBKGVn/qp0cW9MfhKp
	8PJ088TXtYv40AjBzNS/nayn7e/qkaQ0FEeBBO5fk6Zb98KyX6sFeI4BkIcqIXt1xQOKvTPW6jv
	q5DsiBBggP9o5vNxqYXWTz3X8Se/FW9NAHMdvXy5hZdPUzYtWfBzHhPArLQU=
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:19a9:b0:583:c1b9:5ae5 with SMTP id
 5614622812f47-5899a08c603mr31204505b6e.9.1798872398043; Fri, 01 Jan 2027
 22:46:38 -0800 (PST)
Date: Fri, 01 Jan 2027 22:46:38 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b389d4e.6a70fc7c.20349.00b4.GAE@google.com>
Subject: [syzbot] [jfs?] KMSAN: uninit-value in sw842_compress (3)
From: syzbot <syzbot+a611fee16e627d7bf101@syzkaller.appspotmail.com>
To: davem@davemloft.net, haren@us.ibm.com, herbert@gondor.apana.org.au, 
	jfs-discussion@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, shaggy@kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    ec4bfec84a86 Merge tag 'scsi-misc' of git://git.kernel.org..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=10159365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=c06bae6d9b981ade
dashboard link: https://syzkaller.appspot.com/bug?extid=a611fee16e627d7bf101
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=17d6dfbb580000

AI-generated root cause summary:
In fs/jfs/jfs_logmgr.c, lmLogInit() allocates a 36-byte `struct lrd lrd` on the
stack without zero-initializing it, leaving `lrd.aggregate` (4 bytes at offset
12) and the unused trailing portion of the `lrd.log` union (16 bytes at offset
20..35) uninitialized. It then calls lmWriteRecord(), which copies the entire
`LOGRDSIZE` (36 bytes) into the log buffer via memcpy(), and synchronously
writes that page to the underlying block device with lbmWrite(). In the reported
trace, the block device is a loop device backed by a shmem file, so the
uninitialized kernel stack bytes are copied into the shmem folio and
subsequently read during zswap pageout compression in sw842_compress(),
triggering KMSAN. The same uninitialized `struct lrd` pattern also exists in
lmLogSync() and lmLogShutdown() in fs/jfs/jfs_logmgr.c, and in logMOUNT() in
fs/jfs/jfs_mount.c.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a611fee16e627d7bf101

AI patch candidate, your feedback is welcome:
jfs: zero-initialize struct lrd before writing log records
https://lore.kernel.org/all/8bad5b47-b9c1-4b9c-86bd-77466c46d5c9@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+a611fee16e627d7bf101@syzkaller.appspotmail.com

loop0: detected capacity change from 0 to 1024
diRead: diIAGRead returned -5
=========
=====================================================
BUG: KMSAN: uninit-value in check_template lib/842/842_compress.c:393 [inline]
BUG: KMSAN: uninit-value in process_next lib/842/842_compress.c:456 [inline]
BUG: KMSAN: uninit-value in sw842_compress+0x1492/0x5020 lib/842/842_compress.c:545
 check_template lib/842/842_compress.c:393 [inline]
 process_next lib/842/842_compress.c:456 [inline]
 sw842_compress+0x1492/0x5020 lib/842/842_compress.c:545
 crypto842_scompress+0x4e/0x70 crypto/842.c:46
 scomp_acomp_comp_decomp+0xaf2/0x11b0 include/crypto/internal/scompress.h:-1
 scomp_acomp_compress+0x33/0x40 crypto/scompress.c:281
 crypto_acomp_compress+0x598/0xe10 crypto/acompress.c:285
 zswap_compress mm/zswap.c:922 [inline]
 zswap_store_page mm/zswap.c:1550 [inline]
 zswap_store+0x21d9/0x4340 mm/zswap.c:1663
 swap_writeout+0x720/0x1230 mm/page_io.c:249
 shmem_writeout+0x1e67/0x23c0 mm/shmem.c:2034
 pageout mm/vmscan.c:617 [inline]
 shrink_folio_list+0x58d4/0x9bd0 mm/vmscan.c:1857
 reclaim_folio_list+0xd8/0x400 mm/vmscan.c:2643
 reclaim_pages+0x8bc/0xa00 mm/vmscan.c:2680
 madvise_cold_or_pageout_pte_range+0x3674/0x4490 mm/madvise.c:-1
 walk_pmd_range mm/pagewalk.c:147 [inline]
 walk_pud_range mm/pagewalk.c:237 [inline]
 walk_p4d_range mm/pagewalk.c:278 [inline]
 walk_pgd_range+0x1b5f/0x42c0 mm/pagewalk.c:319
 __walk_page_range+0x9be/0xb10 mm/pagewalk.c:427
 walk_page_range_vma_unsafe mm/pagewalk.c:735 [inline]
 walk_page_range_vma+0x419/0x460 mm/pagewalk.c:745
 madvise_vma_behavior+0x6421/0x7f30 mm/madvise.c:-1
 madvise_walk_vmas+0x924/0x14d0 mm/madvise.c:1788
 madvise_do_behavior+0x599/0x730 mm/madvise.c:1984
 do_madvise+0x3f9/0x500 mm/madvise.c:2082
 __do_sys_madvise mm/madvise.c:2091 [inline]
 __se_sys_madvise mm/madvise.c:2089 [inline]
 __ia32_sys_madvise+0xc3/0x140 mm/madvise.c:2089
 ia32_sys_call+0x2529/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:220
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Uninit was stored to memory at:
 get_next_data lib/842/842_compress.c:412 [inline]
 sw842_compress+0xad9/0x5020 lib/842/842_compress.c:522
 crypto842_scompress+0x4e/0x70 crypto/842.c:46
 scomp_acomp_comp_decomp+0xaf2/0x11b0 include/crypto/internal/scompress.h:-1
 scomp_acomp_compress+0x33/0x40 crypto/scompress.c:281
 crypto_acomp_compress+0x598/0xe10 crypto/acompress.c:285
 zswap_compress mm/zswap.c:922 [inline]
 zswap_store_page mm/zswap.c:1550 [inline]
 zswap_store+0x21d9/0x4340 mm/zswap.c:1663
 swap_writeout+0x720/0x1230 mm/page_io.c:249
 shmem_writeout+0x1e67/0x23c0 mm/shmem.c:2034
 pageout mm/vmscan.c:617 [inline]
 shrink_folio_list+0x58d4/0x9bd0 mm/vmscan.c:1857
 reclaim_folio_list+0xd8/0x400 mm/vmscan.c:2643
 reclaim_pages+0x8bc/0xa00 mm/vmscan.c:2680
 madvise_cold_or_pageout_pte_range+0x3674/0x4490 mm/madvise.c:-1
 walk_pmd_range mm/pagewalk.c:147 [inline]
 walk_pud_range mm/pagewalk.c:237 [inline]
 walk_p4d_range mm/pagewalk.c:278 [inline]
 walk_pgd_range+0x1b5f/0x42c0 mm/pagewalk.c:319
 __walk_page_range+0x9be/0xb10 mm/pagewalk.c:427
 walk_page_range_vma_unsafe mm/pagewalk.c:735 [inline]
 walk_page_range_vma+0x419/0x460 mm/pagewalk.c:745
 madvise_vma_behavior+0x6421/0x7f30 mm/madvise.c:-1
 madvise_walk_vmas+0x924/0x14d0 mm/madvise.c:1788
 madvise_do_behavior+0x599/0x730 mm/madvise.c:1984
 do_madvise+0x3f9/0x500 mm/madvise.c:2082
 __do_sys_madvise mm/madvise.c:2091 [inline]
 __se_sys_madvise mm/madvise.c:2089 [inline]
 __ia32_sys_madvise+0xc3/0x140 mm/madvise.c:2089
 ia32_sys_call+0x2529/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:220
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Uninit was stored to memory at:
 memcpy_from_iter lib/iov_iter.c:86 [inline]
 iterate_bvec include/linux/iov_iter.h:123 [inline]
 iterate_and_advance2 include/linux/iov_iter.h:318 [inline]
 iterate_and_advance include/linux/iov_iter.h:344 [inline]
 __copy_from_iter lib/iov_iter.c:257 [inline]
 copy_folio_from_iter_atomic+0xdde/0x3a50 lib/iov_iter.c:487
 generic_perform_write+0xa5c/0x1250 mm/filemap.c:4444
 shmem_file_write_iter+0x2b7/0x2f0 mm/shmem.c:3872
 kiocb_write_iter include/linux/fs.h:2928 [inline]
 lo_rw_aio+0x134c/0x1a20 drivers/block/loop.c:490
 do_req_filebacked drivers/block/loop.c:-1 [inline]
 loop_handle_cmd drivers/block/loop.c:1960 [inline]
 loop_process_work+0xbb6/0x1830 drivers/block/loop.c:1995
 loop_rootcg_workfn+0x2b/0x40 drivers/block/loop.c:2026
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 lmWriteRecord+0x12d0/0x1e30 fs/jfs/jfs_logmgr.c:471
 lmLogInit+0x1fe2/0x2770 fs/jfs/jfs_logmgr.c:1364
 open_inline_log fs/jfs/jfs_logmgr.c:1173 [inline]
 lmLogOpen+0xbd2/0x23d0 fs/jfs/jfs_logmgr.c:1067
 jfs_mount_rw+0xdf/0x9f0 fs/jfs/jfs_mount.c:257
 jfs_fill_super+0xb00/0x1900 fs/jfs/super.c:542
 get_tree_bdev_flags+0x6f2/0x930 fs/super.c:2111
 get_tree_bdev+0x38/0x50 fs/super.c:2134
 jfs_get_tree+0x35/0x40 fs/jfs/super.c:662
 vfs_get_tree+0xae/0x5d0 fs/super.c:2171
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount+0x88a/0x1a60 fs/namespace.c:4170
 path_mount+0x7a2/0x2150 fs/namespace.c:4521
 do_mount fs/namespace.c:4534 [inline]
 __do_sys_mount fs/namespace.c:4761 [inline]
 __se_sys_mount+0x704/0x7f0 fs/namespace.c:4738
 __ia32_sys_mount+0xec/0x180 fs/namespace.c:4738
 ia32_sys_call+0x2ad1/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:22
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Local variable lrd created at:
 lmLogInit+0x41/0x2770 fs/jfs/jfs_logmgr.c:1240
 open_inline_log fs/jfs/jfs_logmgr.c:1173 [inline]
 lmLogOpen+0xbd2/0x23d0 fs/jfs/jfs_logmgr.c:1067

CPU: 1 UID: 0 PID: 6151 Comm: syz-executor469 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
